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
