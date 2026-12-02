class_name MvpEncounters
extends RefCounted

const PERK_BONUS_TOKENS: String = "perk.bonus_tokens"
const PERK_ANCHOR_CENTER: String = "perk.anchor_center"
const PERK_BACKWARD_MASTERY: String = "perk.backward_mastery"


static func create_match_setup(
	match_index: int,
	perks: Array[String],
	chess: ChessModule,
	engine: RuleEngine,
	rng: SeededRNG,
) -> Dictionary:
	var bonus_tokens: int = 2 if perks.has(PERK_BONUS_TOKENS) else 0
	var state: MatchState = null
	var title: String = ""
	var subtitle: String = ""

	if match_index == 1:
		title = TranslationServer.translate("MATCH_1_TITLE")
		subtitle = TranslationServer.translate("MATCH_1_SUB")
		state = (
			chess
			. create_initial_state(
				{
					"match_id": "mvp_match_1",
					"width": 6,
					"height": 6,
					"custom_pieces":
					[
						{
							"id": "wk",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KING,
							"pos": Vector2i(3, 5),
						},
						{
							"id": "wr",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.ROOK,
							"pos": Vector2i(0, 5),
						},
						{
							"id": "wn",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(4, 4),
						},
						{
							"id": "wp1",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 3),
							"has_moved": true,
						},
						{
							"id": "wp2",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 4),
						},
						{
							"id": "bk",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KING,
							"pos": Vector2i(2, 0),
						},
						{
							"id": "br",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.ROOK,
							"pos": Vector2i(5, 0),
						},
						{
							"id": "bn",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(1, 1),
						},
						{
							"id": "bp1",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 2),
							"has_moved": true,
						},
						{
							"id": "bp2",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(4, 1),
						},
					],
				},
				rng,
			)
		)
		engine.attach_rule_to_state(
			state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, "", {"side_step": true}
		)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_DISAPPEARING_TILES)
		(
			engine
			. attach_rule_to_state(
				state,
				ChaosRulesMVP.RULE_FINE_PRINT,
				BossRulebreaker.BOSS_ID,
				{
					"clause_hidden": true,
					"clause_text": "White King leaps like Knight; Pawns step sideways!",
				},
			)
		)
		state.board.set_tile(Vector2i(1, 2), ChaosEnums.TileState.DISAPPEARING_WARN, 4)
		state.board.set_tile(Vector2i(4, 3), ChaosEnums.TileState.DISAPPEARING_WARN, 4)
	elif match_index == 2:
		title = TranslationServer.translate("MATCH_2_TITLE")
		subtitle = TranslationServer.translate("MATCH_2_SUB")
		state = (
			chess
			. create_initial_state(
				{
					"match_id": "mvp_match_2",
					"width": 6,
					"height": 6,
					"custom_pieces":
					[
						{
							"id": "wk",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KING,
							"pos": Vector2i(2, 5),
						},
						{
							"id": "wq",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.QUEEN,
							"pos": Vector2i(1, 4),
						},
						{
							"id": "wn",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(4, 4),
						},
						{
							"id": "wp1",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 3),
							"has_moved": true,
						},
						{
							"id": "wp2",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 3),
							"has_moved": true,
						},
						{
							"id": "bk",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KING,
							"pos": Vector2i(3, 0),
						},
						{
							"id": "bq",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.QUEEN,
							"pos": Vector2i(4, 1),
						},
						{
							"id": "bb",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.BISHOP,
							"pos": Vector2i(1, 1),
						},
						{
							"id": "bp1",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 1),
						},
						{
							"id": "bp2",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 2),
							"has_moved": true,
						},
					],
				},
				rng,
			)
		)
		if perks.has(PERK_BACKWARD_MASTERY):
			engine.attach_rule_to_state(
				state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, ChessConstants.WHITE, {"side_step": true}
			)
		else:
			engine.attach_rule_to_state(
				state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, "", {"side_step": true}
			)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_DISAPPEARING_TILES)
		(
			engine
			. attach_rule_to_state(
				state,
				ChaosRulesMVP.RULE_FINE_PRINT,
				BossRulebreaker.BOSS_ID,
				{
					"clause_hidden": true,
					"clause_text": "White King leaps like Knight; Pawns step sideways!",
				},
			)
		)
		if not perks.has(PERK_ANCHOR_CENTER):
			state.board.set_tile(Vector2i(2, 2), ChaosEnums.TileState.DISAPPEARING_WARN, 3)
		state.board.set_tile(Vector2i(3, 3), ChaosEnums.TileState.DISAPPEARING_WARN, 3)
	else:
		title = TranslationServer.translate("MATCH_3_TITLE")
		subtitle = TranslationServer.translate("MATCH_3_SUB")
		state = chess.create_initial_state({"match_id": "mvp_match_3"}, rng)
		if perks.has(PERK_BACKWARD_MASTERY):
			engine.attach_rule_to_state(
				state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, ChessConstants.WHITE, {"side_step": true}
			)
		else:
			engine.attach_rule_to_state(
				state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, "", {"side_step": true}
			)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_DISAPPEARING_TILES)
		(
			engine
			. attach_rule_to_state(
				state,
				ChaosRulesMVP.RULE_FINE_PRINT,
				BossRulebreaker.BOSS_ID,
				{
					"clause_hidden": true,
					"clause_text": "White King leaps like Knight; Pawns step sideways!",
				},
			)
		)
		if not perks.has(PERK_ANCHOR_CENTER):
			state.board.set_tile(Vector2i(3, 3), ChaosEnums.TileState.DISAPPEARING_WARN, 4)
		state.board.set_tile(Vector2i(4, 4), ChaosEnums.TileState.DISAPPEARING_WARN, 4)

	ChallengeManager.init_player_resources(state, bonus_tokens)
	return {"state": state, "title": title, "subtitle": subtitle}


static func get_draft_options(after_match_index: int) -> Array[Dictionary]:
	if after_match_index == 1:
		return [
			{
				"id": PERK_BONUS_TOKENS,
				"title": TranslationServer.translate("PERK_TOKEN_RESERVE_TITLE"),
				"desc": TranslationServer.translate("PERK_TOKEN_RESERVE_DESC"),
			},
			{
				"id": PERK_ANCHOR_CENTER,
				"title": TranslationServer.translate("PERK_ANCHOR_TITLE"),
				"desc": TranslationServer.translate("PERK_ANCHOR_DESC"),
			},
		]
	return [
		{
			"id": PERK_BACKWARD_MASTERY,
			"title": TranslationServer.translate("PERK_BACKWARD_TITLE"),
			"desc": TranslationServer.translate("PERK_BACKWARD_DESC"),
		},
		{
			"id": PERK_BONUS_TOKENS,
			"title": TranslationServer.translate("PERK_EXTRA_SCRUTINY_TITLE"),
			"desc": TranslationServer.translate("PERK_EXTRA_SCRUTINY_DESC"),
		},
	]
