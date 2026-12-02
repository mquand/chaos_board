extends Control

var _chess: ChessModule = ChessModule.new()
var _engine: RuleEngine = RuleEngine.new()
var _coord: TransactionCoordinator = TransactionCoordinator.new()
var _challenge_mgr: ChallengeManager = ChallengeManager.new()
var _boss: BossRulebreaker = BossRulebreaker.new()
var _bot: TacticalBot = TacticalBot.new()
var _rng: SeededRNG = SeededRNG.new(2026)

var _state: MatchState = null
var _match_index: int = 1
var _drafted_perks: Array[String] = []
var _selected_unit_id: String = ""
var _legal_targets: Dictionary = {}
var _pending_proposal: ProposalRecord = null
var _pending_promo_target: Vector2i = Vector2i(-1, -1)
var _tile_views: Dictionary = {}
var _bot_thinking: bool = false

var _root_vbox: VBoxContainer
var _lbl_title: Label
var _lbl_turn: Label
var _lbl_tokens: Label
var _board_grid: GridContainer
var _rules_box: VBoxContainer
var _boss_portrait: TextureRect
var _boss_claim_box: PanelContainer
var _lbl_boss_claim: Label
var _lbl_boss_tell: Label
var _btn_challenge: Button
var _btn_ignore: Button
var _lbl_verdict: Label
var _log_label: RichTextLabel
var _overlay: ColorRect
var _overlay_box: VBoxContainer
var _banner_panel: PanelContainer
var _banner_label: Label
var _sfx_player: AudioStreamPlayer


func _ready() -> void:
	ChaosRulesMVP.register_all(_engine)
	_coord.set_effect_handler(Callable(ChaosRulesMVP, "handle_effect"))
	_apply_tabletop_theme()
	_build_ui()
	_start_match(1)
	_show_title_screen()


func _apply_tabletop_theme() -> void:
	var th := Theme.new()
	var panel_sb := StyleBoxFlat.new()
	panel_sb.bg_color = Color("#111827")
	panel_sb.border_color = Color("#334155")
	panel_sb.set_border_width_all(2)
	panel_sb.set_corner_radius_all(8)
	panel_sb.set_content_margin_all(12)
	th.set_stylebox("panel", "PanelContainer", panel_sb)

	var btn_norm := StyleBoxFlat.new()
	btn_norm.bg_color = Color("#1e293b")
	btn_norm.border_color = Color("#475569")
	btn_norm.set_border_width_all(2)
	btn_norm.set_corner_radius_all(6)
	btn_norm.set_content_margin_all(8)
	th.set_stylebox("normal", "Button", btn_norm)

	var btn_hover := btn_norm.duplicate() as StyleBoxFlat
	btn_hover.bg_color = Color("#334155")
	btn_hover.border_color = Color("#f59e0b")
	th.set_stylebox("hover", "Button", btn_hover)

	var btn_pressed := btn_norm.duplicate() as StyleBoxFlat
	btn_pressed.bg_color = Color("#0f172a")
	th.set_stylebox("pressed", "Button", btn_pressed)

	theme = th


func _build_ui() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_sfx_player = AudioStreamPlayer.new()
	add_child(_sfx_player)

	var bg := ColorRect.new()
	bg.color = Color("#090d16")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	_root_vbox = VBoxContainer.new()
	_root_vbox.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_root_vbox.add_theme_constant_override("separation", 10)
	add_child(_root_vbox)

	_build_top_bar(_root_vbox)

	var main_hbox := HBoxContainer.new()
	main_hbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
	main_hbox.add_theme_constant_override("separation", 12)
	_root_vbox.add_child(main_hbox)

	_build_left_rail(main_hbox)
	_build_center_board(main_hbox)
	_build_right_rail(main_hbox)
	_build_overlay()
	_build_juice_banner()


func _build_top_bar(parent: VBoxContainer) -> void:
	var bar := PanelContainer.new()
	parent.add_child(bar)
	var hbox := HBoxContainer.new()
	hbox.add_theme_constant_override("separation", 16)
	bar.add_child(hbox)

	_lbl_title = Label.new()
	_lbl_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_lbl_title.add_theme_font_size_override("font_size", 18)
	_lbl_title.add_theme_color_override("font_color", Color("#fbbf24"))
	hbox.add_child(_lbl_title)

	_lbl_turn = Label.new()
	hbox.add_child(_lbl_turn)

	var tok_icon := TextureRect.new()
	tok_icon.texture = AssetCatalog.get_ui_texture("token_challenge")
	tok_icon.custom_minimum_size = Vector2(24, 24)
	tok_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tok_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	hbox.add_child(tok_icon)

	_lbl_tokens = Label.new()
	_lbl_tokens.add_theme_color_override("font_color", Color("#fde047"))
	hbox.add_child(_lbl_tokens)

	var btn_restart := Button.new()
	btn_restart.name = "BtnRestart"
	btn_restart.text = tr("UI_RESTART_MATCH")
	btn_restart.pressed.connect(func() -> void: _start_match(_match_index))
	hbox.add_child(btn_restart)

	var btn_lang := Button.new()
	btn_lang.name = "BtnLang"
	btn_lang.text = "VI" if TranslationServer.get_locale().begins_with("en") else "EN"
	btn_lang.pressed.connect(
		func() -> void:
			var next_loc := "vi" if TranslationServer.get_locale().begins_with("en") else "en"
			TranslationServer.set_locale(next_loc)
			btn_lang.text = "VI" if next_loc == "en" else "EN"
			_refresh_localized_static_ui()
			_refresh_ui()
	)
	hbox.add_child(btn_lang)


func _build_left_rail(parent: HBoxContainer) -> void:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(300, 0)
	parent.add_child(panel)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 10)
	panel.add_child(vbox)

	var hdr := Label.new()
	hdr.name = "RuleInspectorHeader"
	hdr.text = tr("UI_RULE_INSPECTOR")
	hdr.add_theme_font_size_override("font_size", 16)
	hdr.add_theme_color_override("font_color", Color("#34d399"))
	vbox.add_child(hdr)

	_rules_box = VBoxContainer.new()
	_rules_box.add_theme_constant_override("separation", 10)
	vbox.add_child(_rules_box)


func _build_center_board(parent: HBoxContainer) -> void:
	var center := CenterContainer.new()
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center.size_flags_vertical = Control.SIZE_EXPAND_FILL
	parent.add_child(center)

	_board_grid = GridContainer.new()
	_board_grid.add_theme_constant_override("h_separation", 2)
	_board_grid.add_theme_constant_override("v_separation", 2)
	center.add_child(_board_grid)


func _build_right_rail(parent: HBoxContainer) -> void:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(350, 0)
	parent.add_child(panel)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	panel.add_child(vbox)

	var boss_row := HBoxContainer.new()
	boss_row.add_theme_constant_override("separation", 10)
	vbox.add_child(boss_row)

	_boss_portrait = TextureRect.new()
	_boss_portrait.custom_minimum_size = Vector2(96, 96)
	_boss_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_boss_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	boss_row.add_child(_boss_portrait)

	var boss_info := VBoxContainer.new()
	boss_row.add_child(boss_info)
	var b_name := Label.new()
	b_name.name = "BossNameLabel"
	b_name.text = tr("UI_BOSS_NAME")
	b_name.add_theme_font_size_override("font_size", 16)
	b_name.add_theme_color_override("font_color", Color("#f87171"))
	boss_info.add_child(b_name)
	var b_sub := Label.new()
	b_sub.name = "BossSubLabel"
	b_sub.text = tr("UI_BOSS_SUB")
	boss_info.add_child(b_sub)

	_boss_claim_box = PanelContainer.new()
	var claim_sb := StyleBoxFlat.new()
	claim_sb.bg_color = Color("#2a1215")
	claim_sb.border_color = Color("#ef4444")
	claim_sb.set_border_width_all(2)
	claim_sb.set_corner_radius_all(6)
	claim_sb.set_content_margin_all(10)
	_boss_claim_box.add_theme_stylebox_override("panel", claim_sb)
	vbox.add_child(_boss_claim_box)
	var c_vbox := VBoxContainer.new()
	c_vbox.add_theme_constant_override("separation", 6)
	_boss_claim_box.add_child(c_vbox)

	var claim_hdr := HBoxContainer.new()
	c_vbox.add_child(claim_hdr)
	var claim_icon := TextureRect.new()
	claim_icon.texture = AssetCatalog.get_ui_texture("badge_boss_claim")
	claim_icon.custom_minimum_size = Vector2(20, 20)
	claim_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	claim_hdr.add_child(claim_icon)
	var claim_tag := Label.new()
	claim_tag.name = "BossClaimTag"
	claim_tag.text = tr("UI_BOSS_CLAIM_TAG")
	claim_tag.add_theme_color_override("font_color", Color("#fca5a5"))
	claim_hdr.add_child(claim_tag)

	_lbl_boss_claim = Label.new()
	_lbl_boss_claim.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	c_vbox.add_child(_lbl_boss_claim)

	_lbl_boss_tell = Label.new()
	_lbl_boss_tell.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_lbl_boss_tell.add_theme_color_override("font_color", Color("#fcd34d"))
	c_vbox.add_child(_lbl_boss_tell)

	var btn_row := HBoxContainer.new()
	btn_row.add_theme_constant_override("separation", 8)
	c_vbox.add_child(btn_row)
	_btn_challenge = Button.new()
	_btn_challenge.text = tr("UI_CHALLENGE_BTN")
	_btn_challenge.pressed.connect(_on_challenge_pressed)
	btn_row.add_child(_btn_challenge)

	_btn_ignore = Button.new()
	_btn_ignore.text = tr("UI_IGNORE_BTN")
	_btn_ignore.pressed.connect(_on_ignore_pressed)
	btn_row.add_child(_btn_ignore)

	_lbl_verdict = Label.new()
	_lbl_verdict.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_lbl_verdict.add_theme_color_override("font_color", Color("#a7f3d0"))
	vbox.add_child(_lbl_verdict)

	var log_hdr := Label.new()
	log_hdr.name = "MatchLogHeader"
	log_hdr.text = tr("UI_MATCH_LOG")
	vbox.add_child(log_hdr)

	_log_label = RichTextLabel.new()
	_log_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_log_label.scroll_following = true
	vbox.add_child(_log_label)


func _build_overlay() -> void:
	_overlay = ColorRect.new()
	_overlay.color = Color(0, 0, 0, 0.78)
	_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_overlay.visible = false
	add_child(_overlay)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(540, 280)
	center.add_child(panel)

	_overlay_box = VBoxContainer.new()
	_overlay_box.add_theme_constant_override("separation", 12)
	panel.add_child(_overlay_box)


func _build_juice_banner() -> void:
	_banner_panel = PanelContainer.new()
	_banner_panel.visible = false
	_banner_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_banner_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	_banner_panel.custom_minimum_size = Vector2(460, 72)
	add_child(_banner_panel)

	_banner_label = Label.new()
	_banner_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_banner_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_banner_label.add_theme_font_size_override("font_size", 28)
	_banner_panel.add_child(_banner_label)


func _show_title_screen() -> void:
	_clear_overlay()
	var banner := TextureRect.new()
	banner.texture = AssetCatalog.get_key_art()
	banner.custom_minimum_size = Vector2(520, 260)
	banner.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	banner.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_overlay_box.add_child(banner)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	_overlay_box.add_child(row)

	var icon_tr := TextureRect.new()
	icon_tr.texture = load("res://icon.svg") as Texture2D
	icon_tr.custom_minimum_size = Vector2(88, 88)
	icon_tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(icon_tr)

	var title_col := VBoxContainer.new()
	row.add_child(title_col)
	var h1 := Label.new()
	h1.text = tr("TITLE_GAME_NAME")
	h1.add_theme_font_size_override("font_size", 28)
	h1.add_theme_color_override("font_color", Color("#fbbf24"))
	title_col.add_child(h1)
	var tag := Label.new()
	tag.text = tr("TITLE_TAGLINE")
	tag.add_theme_color_override("font_color", Color("#cbd5e1"))
	title_col.add_child(tag)

	var guide := Label.new()
	guide.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	guide.text = tr("TITLE_HOW_TO_PLAY")
	_overlay_box.add_child(guide)

	var btn_row := HBoxContainer.new()
	btn_row.add_theme_constant_override("separation", 10)
	var btn_start := Button.new()
	btn_start.text = tr("TITLE_START_BTN")
	btn_start.pressed.connect(
		func() -> void:
			_overlay.visible = false
			_play_sfx("ui_click")
	)
	btn_row.add_child(btn_start)
	var btn_title_lang := Button.new()
	var is_en: bool = TranslationServer.get_locale().begins_with("en")
	btn_title_lang.text = "Tiếng Việt" if is_en else "English"
	btn_title_lang.pressed.connect(
		func() -> void:
			var next_loc := "vi" if TranslationServer.get_locale().begins_with("en") else "en"
			TranslationServer.set_locale(next_loc)
			_refresh_localized_static_ui()
			_refresh_ui()
			_show_title_screen()
	)
	btn_row.add_child(btn_title_lang)
	_overlay_box.add_child(btn_row)
	_overlay.visible = true


func _start_match(idx: int) -> void:
	_match_index = idx
	_selected_unit_id = ""
	_legal_targets.clear()
	_pending_proposal = null
	_bot_thinking = false
	_overlay.visible = false
	_boss = BossRulebreaker.new()

	var setup: Dictionary = MvpEncounters.create_match_setup(
		idx, _drafted_perks, _chess, _engine, _rng
	)
	_state = setup["state"]
	_lbl_title.text = str(setup["title"])
	_lbl_verdict.text = str(setup["subtitle"])
	_boss_portrait.texture = AssetCatalog.get_boss_portrait("neutral")
	_boss_claim_box.visible = false
	_log_label.clear()
	_append_log(tr("LOG_STARTED") % str(setup["title"]))

	_rebuild_board_grid()
	_refresh_ui()


func _rebuild_board_grid() -> void:
	for child: Node in _board_grid.get_children():
		child.queue_free()
	_tile_views.clear()
	_board_grid.columns = _state.board.width
	var tile_sz: int = 76 if _state.board.width <= 6 else 62

	for y: int in range(_state.board.height):
		for x: int in range(_state.board.width):
			var pos := Vector2i(x, y)
			var btn := Button.new()
			btn.custom_minimum_size = Vector2(tile_sz, tile_sz)
			btn.pressed.connect(_on_tile_pressed.bind(pos))

			var sb := StyleBoxFlat.new()
			btn.add_theme_stylebox_override("normal", sb)

			var hazard := _make_pooled_tex(AssetCatalog.get_board_texture("tile_disappearing_warn"))
			btn.add_child(hazard)

			var cd_lbl := Label.new()
			cd_lbl.position = Vector2(4, 2)
			cd_lbl.visible = false
			btn.add_child(cd_lbl)

			var piece := _make_pooled_tex(null)
			btn.add_child(piece)

			var sel := _make_pooled_tex(AssetCatalog.get_board_texture("marker_selected"))
			btn.add_child(sel)

			var marker := _make_pooled_tex(null)
			btn.add_child(marker)

			_board_grid.add_child(btn)
			_tile_views[GridBoard.pos_key(pos)] = {
				"btn": btn,
				"style": sb,
				"hazard": hazard,
				"countdown": cd_lbl,
				"piece": piece,
				"selected": sel,
				"marker": marker,
			}


func _make_pooled_tex(tex: Texture2D) -> TextureRect:
	var tr := TextureRect.new()
	tr.texture = tex
	tr.visible = tex != null
	tr.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return tr


func _refresh_localized_static_ui() -> void:
	var btn_restart := find_child("BtnRestart", true, false) as Button
	if btn_restart != null:
		btn_restart.text = tr("UI_RESTART_MATCH")
	var btn_lang := find_child("BtnLang", true, false) as Button
	if btn_lang != null:
		btn_lang.text = "VI" if TranslationServer.get_locale().begins_with("en") else "EN"
	var rule_hdr := find_child("RuleInspectorHeader", true, false) as Label
	if rule_hdr != null:
		rule_hdr.text = tr("UI_RULE_INSPECTOR")
	var b_name := find_child("BossNameLabel", true, false) as Label
	if b_name != null:
		b_name.text = tr("UI_BOSS_NAME")
	var b_sub := find_child("BossSubLabel", true, false) as Label
	if b_sub != null:
		b_sub.text = tr("UI_BOSS_SUB")
	var claim_tag := find_child("BossClaimTag", true, false) as Label
	if claim_tag != null:
		claim_tag.text = tr("UI_BOSS_CLAIM_TAG")
	if _btn_challenge != null:
		_btn_challenge.text = tr("UI_CHALLENGE_BTN")
	if _btn_ignore != null:
		_btn_ignore.text = tr("UI_IGNORE_BTN")
	var log_hdr := find_child("MatchLogHeader", true, false) as Label
	if log_hdr != null:
		log_hdr.text = tr("UI_MATCH_LOG")
	if _lbl_title != null:
		_lbl_title.text = tr("MATCH_%d_TITLE" % _match_index)


func _refresh_ui() -> void:
	_lbl_turn.text = (
		(tr("UI_TURN_PLAYER") % [_state.turn_index])
		if _state.current_actor == ChessConstants.WHITE
		else (tr("UI_TURN_BOSS") % [_state.turn_index])
	)
	_lbl_tokens.text = (
		"%d / %d"
		% [
			ChallengeManager.get_tokens(_state),
			ChallengeManager.MAX_TOKENS,
		]
	)
	_refresh_board_tiles()
	_refresh_rule_inspector()


func _refresh_board_tiles() -> void:
	for y: int in range(_state.board.height):
		for x: int in range(_state.board.width):
			var pos := Vector2i(x, y)
			var key: String = GridBoard.pos_key(pos)
			var view: Dictionary = _tile_views[key]
			var sb: StyleBoxFlat = view["style"] as StyleBoxFlat
			var hazard: TextureRect = view["hazard"] as TextureRect
			var cd_lbl: Label = view["countdown"] as Label
			var piece_tr: TextureRect = view["piece"] as TextureRect
			var sel_tr: TextureRect = view["selected"] as TextureRect
			var marker_tr: TextureRect = view["marker"] as TextureRect

			var is_light: bool = (x + y) % 2 == 0
			var t_state: int = _state.board.get_tile_state(pos)
			sb.bg_color = Color("#334155") if is_light else Color("#1e293b")
			sb.set_border_width_all(0)
			hazard.visible = false
			cd_lbl.visible = false

			if t_state == ChaosEnums.TileState.VOID:
				sb.bg_color = Color("#020617")
				hazard.texture = AssetCatalog.get_board_texture("tile_void")
				hazard.visible = true
			elif t_state == ChaosEnums.TileState.DISAPPEARING_WARN:
				hazard.texture = AssetCatalog.get_board_texture("tile_disappearing_warn")
				hazard.visible = true
				var cd: int = _state.board.get_tile_countdown(pos)
				cd_lbl.text = str(cd)
				cd_lbl.visible = true
				if cd <= 1:
					sb.border_color = Color("#f97316")
					sb.set_border_width_all(3)

			if _legal_targets.has(key):
				var cands: Array = _legal_targets[key]
				var is_cap: bool = not str(cands[0].get("capture_unit_id", "")).is_empty()
				var m_name: String = "marker_capture" if is_cap else "marker_legal_move"
				marker_tr.texture = AssetCatalog.get_board_texture(m_name)
				marker_tr.visible = true
				if not str(cands[0].get("source_rule", "")).is_empty():
					sb.border_color = Color("#22d3ee")
					sb.set_border_width_all(3)
			else:
				marker_tr.visible = false

			var unit: Unit = _state.get_unit_at(pos)
			if unit != null:
				piece_tr.texture = AssetCatalog.get_piece_texture(
					unit.controller_id, unit.unit_type
				)
				piece_tr.visible = true
				sel_tr.visible = (unit.id == _selected_unit_id)
			else:
				piece_tr.visible = false
				sel_tr.visible = false


func _refresh_rule_inspector() -> void:
	for c: Node in _rules_box.get_children():
		c.queue_free()
	for r: Dictionary in _engine.get_public_rules_view(_state):
		var card := VBoxContainer.new()
		var row := HBoxContainer.new()
		var badge := TextureRect.new()
		badge.texture = AssetCatalog.get_ui_texture("badge_active_rule")
		badge.custom_minimum_size = Vector2(20, 20)
		badge.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		row.add_child(badge)

		var title := Label.new()
		var rule_id: String = str(r.get("rule_id", ""))
		var localized_name: String = str(r["display_name"])
		var localized_desc: String = str(r["description"])
		if rule_id == ChaosRulesMVP.RULE_BACKWARD_PAWNS:
			localized_name = tr("RULE_BACKWARD_PAWNS_NAME")
			localized_desc = tr("RULE_BACKWARD_PAWNS_DESC")
		elif rule_id == ChaosRulesMVP.RULE_DISAPPEARING_TILES:
			localized_name = tr("RULE_DISAPPEARING_TILES_NAME")
			localized_desc = tr("RULE_DISAPPEARING_TILES_DESC")
		elif rule_id == ChaosRulesMVP.RULE_FINE_PRINT:
			localized_name = tr("RULE_FINE_PRINT_NAME")
			localized_desc = (
				tr("RULE_FINE_PRINT_STOLEN_DESC")
				if bool(r["stolen_by_player"])
				else tr("RULE_FINE_PRINT_DESC")
			)

		var tag: String = tr("RULE_STOLEN_TAG") if bool(r["stolen_by_player"]) else ""
		title.text = "%s%s" % [localized_name, tag]
		if bool(r["stolen_by_player"]):
			title.add_theme_color_override("font_color", Color("#22d3ee"))
		row.add_child(title)
		card.add_child(row)

		var desc := Label.new()
		desc.text = localized_desc
		desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		card.add_child(desc)
		_rules_box.add_child(card)


func _on_tile_pressed(pos: Vector2i) -> void:
	if _state.phase == ChaosEnums.MatchPhase.MATCH_END or _bot_thinking:
		return
	if _state.current_actor != ChessConstants.WHITE or _pending_proposal != null:
		return

	var key: String = GridBoard.pos_key(pos)
	if _legal_targets.has(key):
		var cands: Array = _legal_targets[key]
		if cands.size() > 1 and not str(cands[0].get("promotion", "")).is_empty():
			_pending_promo_target = pos
			_show_promotion_overlay()
		else:
			_submit_player_move(pos, str(cands[0].get("promotion", "")))
		return

	var unit: Unit = _state.get_unit_at(pos)
	if unit != null and unit.controller_id == ChessConstants.WHITE:
		_selected_unit_id = unit.id
		_compute_legal_targets_for_selected()
		_play_sfx("ui_select")
		_refresh_board_tiles()


func _compute_legal_targets_for_selected() -> void:
	_legal_targets.clear()
	var cands: Array = _engine.transform_candidates(
		_state, _chess.generate_candidates(_state, ChessConstants.WHITE)
	)
	for c: Dictionary in cands:
		if str(c["unit_id"]) != _selected_unit_id:
			continue
		if not str(c.get("source_rule", "")).is_empty():
			var sim := _state.duplicate_for_sim()
			_chess.apply_sim_move(sim, ChessConstants.WHITE, c)
			if _chess.is_in_check(sim, ChessConstants.WHITE):
				continue
		var k: String = GridBoard.pos_key(c["to"])
		if not _legal_targets.has(k):
			_legal_targets[k] = []
		_legal_targets[k].append(c)


func _submit_player_move(to_pos: Vector2i, promo: String = "") -> void:
	var req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": _selected_unit_id, "to": to_pos, "promotion": promo},
			_state.state_version,
		)
	)
	var out: Dictionary = _coord.execute_action(_state, req, _chess, _engine)
	var res: ActionResult = out["result"]
	_state = out["state"]
	_selected_unit_id = ""
	_legal_targets.clear()

	if res.status == ChaosEnums.ActionStatus.COMMITTED:
		_handle_committed_events(res.committed_events, tr("LOG_PLAYER_MOVED") % str(to_pos))
		_refresh_ui()
		if _state.phase == ChaosEnums.MatchPhase.MATCH_END:
			_show_match_end_overlay()
		else:
			_begin_boss_turn()
	else:
		_lbl_verdict.text = tr("LOG_REJECTED") % res.reason_code
		_refresh_ui()


func _begin_boss_turn() -> void:
	var prop: ProposalRecord = _boss.maybe_create_proposal(_state, _rng)
	if prop != null:
		_challenge_mgr.submit_boss_proposal(_state, prop, _chess, _engine)
		_pending_proposal = prop
		_boss_portrait.texture = AssetCatalog.get_boss_portrait("bluff")
		_boss_claim_box.visible = true
		_lbl_boss_claim.text = prop.claim_text
		_lbl_boss_tell.text = tr("BOSS_TELL_FMT") % prop.tell_hint
		_btn_challenge.disabled = ChallengeManager.get_tokens(_state) < 1
		_play_sfx("rule_reveal")
	else:
		_execute_bot_move()


func _on_challenge_pressed() -> void:
	if _pending_proposal == null:
		return
	_boss.observe_player_challenge()
	_play_sfx("challenge_trigger")
	var res: Dictionary = _challenge_mgr.resolve_proposal(_state, _pending_proposal, true, _engine)
	var outcome: int = int(res["challenge_result"])
	if outcome == ChaosEnums.ChallengeResult.SUCCESS:
		_boss_portrait.texture = AssetCatalog.get_boss_portrait("caught")
		var extra: String = tr("VERDICT_STOLE_FP") if bool(res["fine_print_stolen"]) else ""
		var cracked_note: String = _crack_tile_under_boss_piece()
		_lbl_verdict.text = "%s%s" % [tr("VERDICT_CHALLENGE_SUCCESS") % extra, cracked_note]
		var log_ok: String = tr("LOG_CHALLENGE_SUCCESS")
		_append_log("%s (%s)%s" % [log_ok, _pending_proposal.verdict_reason, cracked_note])
		_trigger_juice_banner(tr("BANNER_CAUGHT") % extra, Color("#10b981"))
		_shake_root()
	else:
		_boss_portrait.texture = AssetCatalog.get_boss_portrait("neutral")
		_lbl_verdict.text = tr("VERDICT_CHALLENGE_FAIL")
		_append_log(tr("LOG_CHALLENGE_FAIL"))
		_trigger_juice_banner(tr("BANNER_CLAIM_TRUE"), Color("#ef4444"))
	_pending_proposal = null
	_boss_claim_box.visible = false
	_refresh_ui()
	_execute_bot_move()


func _on_ignore_pressed() -> void:
	if _pending_proposal == null:
		return
	var was_truthful: bool = _pending_proposal.is_truthful
	_challenge_mgr.resolve_proposal(_state, _pending_proposal, false, _engine)
	if not was_truthful:
		_lbl_verdict.text = tr("VERDICT_IGNORE_BLUFF")
		_append_log(tr("LOG_ENGINE_BLOCKED"))
	_pending_proposal = null
	_boss_claim_box.visible = false
	_boss_portrait.texture = AssetCatalog.get_boss_portrait("neutral")
	_refresh_ui()
	_execute_bot_move()


func _execute_bot_move() -> void:
	ChallengeManager.tick_bluff_lock(_state)
	_bot_thinking = true
	_refresh_ui()
	(
		_bot
		. choose_action_async(
			_state,
			ChessConstants.BLACK,
			_chess,
			_engine,
			_rng,
			Callable(self, "_on_bot_action_ready"),
		)
	)


func _on_bot_action_ready(req: ActionRequest) -> void:
	_bot_thinking = false
	if req == null:
		_refresh_ui()
		return
	var effects: Array[Dictionary] = [{"type": ChaosRulesMVP.EFFECT_TICK_DISAPPEARING_TILES}]
	if _state.turn_index % 2 == 0:
		effects.append({"type": ChaosRulesMVP.EFFECT_SPAWN_DISAPPEARING_TILE, "countdown": 3})
	var out: Dictionary = _coord.execute_action(_state, req, _chess, _engine, effects)
	var res: ActionResult = out["result"]
	_state = out["state"]
	if res.status == ChaosEnums.ActionStatus.COMMITTED:
		_handle_committed_events(res.committed_events, tr("LOG_BOSS_MOVED"))
	_refresh_ui()
	if _state.phase == ChaosEnums.MatchPhase.MATCH_END:
		_show_match_end_overlay()


func _handle_committed_events(events: Array[GameEvent], fallback_msg: String) -> void:
	var captured: bool = false
	for ev: GameEvent in events:
		_boss.observe_player_action(ev.event_type)
		if ev.event_type == "unit_captured":
			captured = true
		elif ev.event_type == "unit_moved":
			_animate_move_ghost(ev.payload)
	_play_sfx("piece_capture" if captured else "piece_move")
	_append_log(fallback_msg)


func _animate_move_ghost(payload: Dictionary) -> void:
	var from_arr: Array = payload.get("from", [])
	var to_arr: Array = payload.get("to", [])
	if from_arr.size() < 2 or to_arr.size() < 2:
		return
	var from_k: String = GridBoard.pos_key(Vector2i(int(from_arr[0]), int(from_arr[1])))
	var to_k: String = GridBoard.pos_key(Vector2i(int(to_arr[0]), int(to_arr[1])))
	if not _tile_views.has(from_k) or not _tile_views.has(to_k):
		return
	var actor: String = str(payload.get("actor", ChessConstants.WHITE))
	var to_pos := Vector2i(int(to_arr[0]), int(to_arr[1]))
	var unit: Unit = _state.get_unit_at(to_pos)
	if unit == null:
		return
	var from_btn: Button = _tile_views[from_k]["btn"] as Button
	var to_btn: Button = _tile_views[to_k]["btn"] as Button
	var ghost := TextureRect.new()
	ghost.texture = AssetCatalog.get_piece_texture(actor, unit.unit_type)
	ghost.size = to_btn.size
	ghost.global_position = from_btn.global_position
	ghost.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ghost.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ghost.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ghost)
	var tw := create_tween()
	(
		tw
		. tween_property(ghost, "global_position", to_btn.global_position, 0.12)
		. set_trans(Tween.TRANS_CUBIC)
		. set_ease(Tween.EASE_OUT)
	)
	tw.tween_callback(ghost.queue_free)


func _trigger_juice_banner(text: String, border_col: Color) -> void:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("#0f172a")
	sb.border_color = border_col
	sb.set_border_width_all(4)
	sb.set_corner_radius_all(10)
	_banner_panel.add_theme_stylebox_override("panel", sb)
	_banner_label.text = text
	_banner_label.add_theme_color_override("font_color", border_col)
	_banner_panel.visible = true
	_banner_panel.modulate = Color(1, 1, 1, 1)
	var tw := create_tween()
	tw.tween_interval(0.9)
	tw.tween_property(_banner_panel, "modulate:a", 0.0, 0.35)
	tw.tween_callback(func() -> void: _banner_panel.visible = false)


func _shake_root() -> void:
	var tw := create_tween()
	for offset_x: float in [-8.0, 8.0, -5.0, 5.0, 0.0]:
		tw.tween_property(_root_vbox, "position:x", offset_x, 0.04)


func _show_promotion_overlay() -> void:
	_clear_overlay()
	var lbl := Label.new()
	lbl.text = tr("PROMO_CHOOSE")
	_overlay_box.add_child(lbl)
	for p_type: String in ChessConstants.PROMOTION_TYPES:
		var btn := Button.new()
		btn.text = tr("PROMO_%s" % p_type.to_upper())
		btn.pressed.connect(
			func() -> void:
				_overlay.visible = false
				_submit_player_move(_pending_promo_target, p_type)
		)
		_overlay_box.add_child(btn)
	_overlay.visible = true


func _show_match_end_overlay() -> void:
	_clear_overlay()
	var won: bool = _state.winner_id == ChessConstants.WHITE
	var lbl := Label.new()
	if won:
		lbl.text = tr("END_VICTORY")
	elif _state.is_draw:
		lbl.text = tr("END_DRAW") % _state.draw_reason
	else:
		lbl.text = tr("END_DEFEAT")
	_overlay_box.add_child(lbl)

	if won and _match_index < 3:
		var draft_lbl := Label.new()
		draft_lbl.text = tr("END_DRAFT_PROMPT")
		_overlay_box.add_child(draft_lbl)
		for opt: Dictionary in MvpEncounters.get_draft_options(_match_index):
			var btn := Button.new()
			btn.text = "%s — %s" % [str(opt["title"]), str(opt["desc"])]
			btn.pressed.connect(
				func() -> void:
					_drafted_perks.append(str(opt["id"]))
					_start_match(_match_index + 1)
			)
			_overlay_box.add_child(btn)
	else:
		var btn_retry := Button.new()
		btn_retry.text = tr("END_PLAY_NEW_RUN") if won else tr("END_RETRY_MATCH")
		btn_retry.pressed.connect(
			func() -> void:
				if won:
					_drafted_perks.clear()
					_start_match(1)
				else:
					_start_match(_match_index)
		)
		_overlay_box.add_child(btn_retry)
	_overlay.visible = true


func _clear_overlay() -> void:
	for c: Node in _overlay_box.get_children():
		c.queue_free()


func _append_log(line: String) -> void:
	_log_label.append_text("- %s\n" % line)


func _crack_tile_under_boss_piece() -> String:
	var best_unit: Unit = null
	var keys: Array = _state.units.keys()
	keys.sort()
	for uid: String in keys:
		var u: Unit = _state.units[uid] as Unit
		if u.controller_id != ChessConstants.BLACK or u.unit_type == ChessConstants.KING:
			continue
		if _state.board.get_tile_state(u.pos) == ChaosEnums.TileState.NORMAL:
			best_unit = u
			break
	if best_unit == null:
		return ""
	_state.board.set_tile(best_unit.pos, ChaosEnums.TileState.DISAPPEARING_WARN, 2)
	return " " + (tr("VERDICT_CRACKED_TILE") % [best_unit.pos.x, best_unit.pos.y])


func _play_sfx(sfx_name: String) -> void:
	var stream: AudioStream = AssetCatalog.get_sfx(sfx_name)
	if stream != null:
		_sfx_player.stream = stream
		_sfx_player.play()
