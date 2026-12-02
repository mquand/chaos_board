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
	for r: Dictionary in state.active_rules:
		if str(r.get("definition_id", "")) == ChaosRulesMVP.RULE_FINE_PRINT:
			has_fine_print = true
			break

	var pid: String = "prop_%d" % _proposal_counter
	_proposal_counter += 1

	# Adaptive: if player challenges frequently, mix in a truthful claim 40% of the time
	var roll: float = rng.randf_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR)
	if player_challenge_count >= 2 and roll < 0.4:
		var prop_true := (
			ProposalRecord
			. new(
				pid,
				BOSS_ID,
				ProposalRecord.TYPE_CLAIM,
				"By official decree, Chess Kings cannot be left in check!",
				{"type": "rule_active", "rule_id": "nonexistent", "expected_active": false},
			)
		)
		prop_true.tell_hint = "Calm tone, no flickering seal."
		return prop_true

	if has_fine_print:
		var prop_fp := (
			ProposalRecord
			. new(
				pid,
				BOSS_ID,
				ProposalRecord.TYPE_CLAIM,
				"Fine Print Clause #4: My pieces are immune to captures this turn!",
				{
					"type": "rule_active",
					"rule_id": "rule.chaos.fake.capture_immunity",
					"expected_active": true,
				},
			)
		)
		prop_fp.fine_print_rule_id = ChaosRulesMVP.RULE_FINE_PRINT
		prop_fp.tell_hint = "Smug grin; wax seal flickers over the contract."
		return prop_fp

	# Default Rulebreaker bluff: illegal move proposal (e.g. Pawn jumping 3 squares)
	var black_units: Array[Unit] = state.get_units_for_controller(ChessConstants.BLACK)
	var sample_unit_id: String = black_units[0].id if not black_units.is_empty() else "b_pawn_0"
	var prop_illegal := (
		ProposalRecord
		. new(
			pid,
			BOSS_ID,
			ProposalRecord.TYPE_ILLEGAL_ACTION,
			"Special Rule: My unit %s teleports straight to (0, 5)!" % sample_unit_id,
			{
				"type": "action",
				"action":
				{
					"action_type": ChessModule.ACTION_MOVE,
					"actor_id": ChessConstants.BLACK,
					"payload": {"unit_id": sample_unit_id, "to": Vector2i(0, 5)},
				},
			},
		)
	)
	prop_illegal.tell_hint = "Boss avoids looking at the Rulebook."
	return prop_illegal
