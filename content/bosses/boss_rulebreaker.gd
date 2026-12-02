class_name BossRulebreaker
extends RefCounted

const BOSS_ID: String = "boss.rulebreaker"

var player_challenge_count: int = 0
var player_capture_count: int = 0
var _proposal_counter: int = 1


func observe_player_action(ev_type: String) -> void:
	if ev_type == "unit_captured":
		player_capture_count += 1


func observe_player_challenge() -> void:
	player_challenge_count += 1


func maybe_create_proposal(
	state: MatchState,
	rng: SeededRNG,
) -> ProposalRecord:
	if int(state.resources.get(ChallengeManager.RESOURCE_BLUFF_LOCK, 0)) > 0:
		return null

	var has_fine_print: bool = false
	var has_backward: bool = false
	var has_disappearing: bool = false
	for r: Dictionary in state.active_rules:
		var def_id: String = str(r.get("definition_id", ""))
		var rdata: Dictionary = r.get("runtime_data", {})
		var not_stolen: bool = not bool(rdata.get("stolen_by_player", false))
		if def_id == ChaosRulesMVP.RULE_FINE_PRINT and not_stolen:
			has_fine_print = true
		elif def_id == ChaosRulesMVP.RULE_BACKWARD_PAWNS:
			has_backward = true
		elif def_id == ChaosRulesMVP.RULE_DISAPPEARING_TILES:
			has_disappearing = true

	var pid: String = "prop_%d" % _proposal_counter
	_proposal_counter += 1

	# Guaranteed Fine Print bluff on first encounter (preserves test invariant)
	if has_fine_print and player_challenge_count == 0:
		return _build_fine_print_bluff(pid, rng)

	# Adaptive mix: after 1+ challenge or turn 2+, Boss mixes Truthful Traps (35%) with Wacky Bluffs
	var roll: float = rng.randf_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR)
	if (player_challenge_count >= 1 or state.turn_index >= 3) and roll < 0.35:
		return _build_truthful_trap(pid, has_backward, has_disappearing, rng)

	if has_fine_print and rng.randf_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR) < 0.5:
		return _build_fine_print_bluff(pid, rng)

	return _build_wacky_bluff(pid, state, rng)


func _build_fine_print_bluff(pid: String, rng: SeededRNG) -> ProposalRecord:
	var prop_fp := (
		ProposalRecord
		. new(
			pid,
			BOSS_ID,
			ProposalRecord.TYPE_CLAIM,
			TranslationServer.translate("BOSS_CLAIM_FINE_PRINT"),
			{
				"type": "rule_active",
				"rule_id": "rule.chaos.fake.capture_immunity",
				"expected_active": true,
			},
		)
	)
	prop_fp.fine_print_rule_id = ChaosRulesMVP.RULE_FINE_PRINT
	prop_fp.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_SMUG")
	return prop_fp


func _build_truthful_trap(
	pid: String,
	has_backward: bool,
	has_disappearing: bool,
	rng: SeededRNG,
) -> ProposalRecord:
	var options: Array[Dictionary] = [
		{
			"claim": TranslationServer.translate("BOSS_CLAIM_TRUE_DECREE"),
			"target": {"type": "rule_active", "rule_id": "nonexistent", "expected_active": false},
		}
	]
	if has_backward:
		options.append(
			{
				"claim": TranslationServer.translate("BOSS_CLAIM_TRUE_BACKWARD"),
				"target": {
					"type": "rule_active",
					"rule_id": ChaosRulesMVP.RULE_BACKWARD_PAWNS,
					"expected_active": true,
				},
			}
		)
	if has_disappearing:
		options.append(
			{
				"claim": TranslationServer.translate("BOSS_CLAIM_TRUE_VOID"),
				"target": {
					"type": "rule_active",
					"rule_id": ChaosRulesMVP.RULE_DISAPPEARING_TILES,
					"expected_active": true,
				},
			}
		)
	var pick: int = rng.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, options.size() - 1)
	var chosen: Dictionary = options[pick]
	var prop := ProposalRecord.new(
		pid, BOSS_ID, ProposalRecord.TYPE_CLAIM, str(chosen["claim"]), chosen["target"]
	)
	var fake_nervous: bool = rng.randf_domain(SeededRNG.DOMAIN_BOSS_PRESENTATION) < 0.25
	prop.tell_hint = (
		TranslationServer.translate("BOSS_TELL_FAKE_NERVOUS")
		if fake_nervous
		else TranslationServer.translate("BOSS_TELL_CALM")
	)
	return prop


func _build_wacky_bluff(pid: String, state: MatchState, rng: SeededRNG) -> ProposalRecord:
	var variant: int = rng.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, 3)
	if variant == 0:
		var black_units: Array[Unit] = state.get_units_for_controller(ChessConstants.BLACK)
		var sample_unit: Unit = null
		for u: Unit in black_units:
			if u.unit_type != ChessConstants.KING:
				sample_unit = u
				break
		if sample_unit == null and not black_units.is_empty():
			sample_unit = black_units[0]
		var sample_unit_id: String = sample_unit.id if sample_unit != null else "b_pawn_0"
		var target_pos := Vector2i(0, state.board.height - 1)
		for wu: Unit in state.get_units_for_controller(ChessConstants.WHITE):
			if wu.unit_type == ChessConstants.KING:
				target_pos = Vector2i(wu.pos.x, maxi(0, wu.pos.y - 1))
				break
		var prop_illegal := (
			ProposalRecord
			. new(
				pid,
				BOSS_ID,
				ProposalRecord.TYPE_ILLEGAL_ACTION,
				TranslationServer.translate("BOSS_CLAIM_BLUFF_TELEPORT")
				% [sample_unit_id, target_pos.x, target_pos.y],
				{
					"type": "action",
					"action":
					{
						"action_type": ChessModule.ACTION_MOVE,
						"actor_id": ChessConstants.BLACK,
						"payload": {"unit_id": sample_unit_id, "to": target_pos},
					},
				},
			)
		)
		prop_illegal.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_NERVOUS")
		return prop_illegal

	var claim_keys: Array[String] = [
		"BOSS_CLAIM_BLUFF_SIDE_CAPTURE",
		"BOSS_CLAIM_BLUFF_TUESDAY_BAN",
		"BOSS_CLAIM_BLUFF_CASTLE_TAX",
	]
	var key: String = claim_keys[variant - 1]
	var prop_fake := (
		ProposalRecord
		. new(
			pid,
			BOSS_ID,
			ProposalRecord.TYPE_CLAIM,
			TranslationServer.translate(key),
			{
				"type": "rule_active",
				"rule_id": "rule.chaos.fake.%d" % variant,
				"expected_active": true,
			},
		)
	)
	prop_fake.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_NERVOUS")
	return prop_fake


func _pick_bluff_tell(rng: SeededRNG, default_key: String) -> String:
	var poker: bool = rng.randf_domain(SeededRNG.DOMAIN_BOSS_PRESENTATION) < 0.3
	if poker:
		return TranslationServer.translate("BOSS_TELL_POKER")
	return TranslationServer.translate(default_key)


func perform_amalgam_proposal(state: MatchState, rng: SeededRNG) -> ProposalRecord:
	if int(state.resources.get(ChallengeManager.RESOURCE_BLUFF_LOCK, 0)) > 0:
		return null
	var pid: String = "amalgam_prop_%d" % _proposal_counter
	_proposal_counter += 1

	var roll: float = rng.randf_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR)
	# Mix 30% truthful rules/moves when player has challenged before or after turn 2
	if (player_challenge_count >= 1 or state.turn_index >= 3) and roll < 0.3:
		var b_bench: Array = ChaosAmalgamRules.get_bench(state, ChessConstants.BLACK)
		if not b_bench.is_empty():
			var drop_pos := _find_empty_tile_near_center(state, rng)
			if drop_pos != Vector2i(-1, -1):
				var dropped_type: String = str(b_bench[0])
				var dropped: Unit = ChaosAmalgamRules.drop_from_bench(
					state, ChessConstants.BLACK, 0, drop_pos
				)
				if dropped != null:
					var prop_drop := ProposalRecord.new(
						pid,
						BOSS_ID,
						ProposalRecord.TYPE_CLAIM,
						TranslationServer.translate("BOSS_AMALGAM_TRUE_DROP")
						% [dropped_type.to_upper(), drop_pos.x, drop_pos.y],
						{"is_truthful": true, "reason": "Legal Shogi Reserve Drop."}
					)
					prop_drop.is_truthful = true
					prop_drop.verdict_reason = "Legal Shogi Reserve Drop."
					prop_drop.tell_hint = TranslationServer.translate("BOSS_TELL_CALM")
					return prop_drop

		var prop_true := ProposalRecord.new(
			pid,
			BOSS_ID,
			ProposalRecord.TYPE_CLAIM,
			TranslationServer.translate("BOSS_AMALGAM_TRUE_CARO"),
			{"is_truthful": true, "reason": "Caro 4-in-a-row strike is active."}
		)
		prop_true.is_truthful = true
		prop_true.verdict_reason = "Caro 4-in-a-row strike is active."
		prop_true.tell_hint = TranslationServer.translate("BOSS_TELL_FAKE_NERVOUS")
		return prop_true

	# Real on-board cheating! (Mutates board temporarily until caught or ignored)
	var cheat_roll: int = rng.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, 2)
	if cheat_roll == 0:
		var empty_pos := _find_empty_tile_near_center(state, rng)
		if empty_pos != Vector2i(-1, -1):
			var fake_id: String = "cheat_b_%d" % _proposal_counter
			var u := Unit.new(fake_id, ChessConstants.KNIGHT, ChessConstants.BLACK, empty_pos)
			state.units[fake_id] = u
			var prop_spawn := ProposalRecord.new(
				pid,
				BOSS_ID,
				ProposalRecord.TYPE_ILLEGAL_ACTION,
				TranslationServer.translate("BOSS_CHEAT_SPAWN") % [empty_pos.x, empty_pos.y],
				{
					"is_truthful": false,
					"cheat_kind": "spawn_unit",
					"unit_id": fake_id,
					"reason": "Boss illegally spawned a Knight out of thin air!",
				}
			)
			prop_spawn.is_truthful = false
			prop_spawn.fine_print_rule_id = ChaosRulesMVP.RULE_FINE_PRINT
			prop_spawn.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_NERVOUS")
			return prop_spawn

	if cheat_roll == 1:
		var victim: Unit = null
		for wu: Unit in state.get_units_for_controller(ChessConstants.WHITE):
			if wu.unit_type != ChessConstants.KING:
				victim = wu
				break
		if victim != null:
			var saved: Dictionary = victim.to_dict()
			state.units.erase(victim.id)
			var prop_caro := ProposalRecord.new(
				pid,
				BOSS_ID,
				ProposalRecord.TYPE_ILLEGAL_ACTION,
				TranslationServer.translate("BOSS_CHEAT_FAKE_CARO")
				% [victim.pos.x, victim.pos.y],
				{
					"is_truthful": false,
					"cheat_kind": "fake_caro_zap",
					"saved_unit": saved,
					"reason": "Boss triggered fake Caro strike with only 2 pieces!",
				}
			)
			prop_caro.is_truthful = false
			prop_caro.fine_print_rule_id = ChaosRulesMVP.RULE_FINE_PRINT
			prop_caro.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_SMUG")
			return prop_caro

	# Cheat 2: Illegal teleport of a Black unit behind White lines
	var mover: Unit = null
	for bu: Unit in state.get_units_for_controller(ChessConstants.BLACK):
		if bu.unit_type != ChessConstants.KING:
			mover = bu
			break
	var dest: Vector2i = _find_empty_tile_near_center(state, rng)
	if mover != null and dest != Vector2i(-1, -1):
		var old_pos: Vector2i = mover.pos
		mover.pos = dest
		var prop_tp := ProposalRecord.new(
			pid,
			BOSS_ID,
			ProposalRecord.TYPE_ILLEGAL_ACTION,
			TranslationServer.translate("BOSS_CHEAT_TELEPORT") % [dest.x, dest.y],
			{
				"is_truthful": false,
				"cheat_kind": "teleport",
				"unit_id": mover.id,
				"old_pos": [old_pos.x, old_pos.y],
				"reason": "Boss illegally teleported a piece across the board!",
			}
		)
		prop_tp.is_truthful = false
		prop_tp.fine_print_rule_id = ChaosRulesMVP.RULE_FINE_PRINT
		prop_tp.tell_hint = _pick_bluff_tell(rng, "BOSS_TELL_NERVOUS")
		return prop_tp

	return maybe_create_proposal(state, rng)


static func revert_amalgam_cheat(state: MatchState, prop: ProposalRecord) -> void:
	if prop == null or prop.is_truthful:
		return
	var t: Dictionary = prop.truth_target
	var kind: String = str(t.get("cheat_kind", ""))
	if kind == "spawn_unit":
		state.units.erase(str(t.get("unit_id", "")))
	elif kind == "fake_caro_zap":
		var saved: Dictionary = t.get("saved_unit", {})
		if not saved.is_empty():
			var restored: Unit = Unit.from_dict(saved)
			state.units[restored.id] = restored
	elif kind == "teleport":
		var uid: String = str(t.get("unit_id", ""))
		var old_arr: Array = t.get("old_pos", [])
		if state.units.has(uid) and old_arr.size() >= 2:
			var u: Unit = state.units[uid] as Unit
			u.pos = Vector2i(int(old_arr[0]), int(old_arr[1]))


func _find_empty_tile_near_center(state: MatchState, rng: SeededRNG) -> Vector2i:
	var empties: Array[Vector2i] = []
	for y: int in range(1, state.board.height - 1):
		for x: int in range(state.board.width):
			var p := Vector2i(x, y)
			if state.board.is_walkable(p) and state.get_unit_at(p) == null:
				empties.append(p)
	if empties.is_empty():
		return Vector2i(-1, -1)
	var idx: int = rng.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, empties.size() - 1)
	return empties[idx]
