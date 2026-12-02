class_name ChallengeManager
extends RefCounted

const STARTING_TOKENS: int = 3
const MAX_TOKENS: int = 5
const BLUFF_LOCK_TURNS: int = 2
const RESOURCE_TOKENS: String = "challenge_tokens"
const RESOURCE_BLUFF_LOCK: String = "boss_bluff_locked_turns"


static func init_player_resources(state: MatchState, bonus_tokens: int = 0) -> void:
	var tokens: int = mini(STARTING_TOKENS + bonus_tokens, MAX_TOKENS)
	state.resources[RESOURCE_TOKENS] = tokens
	state.resources[RESOURCE_BLUFF_LOCK] = 0


static func get_tokens(state: MatchState) -> int:
	return int(state.resources.get(RESOURCE_TOKENS, STARTING_TOKENS))


static func tick_bluff_lock(state: MatchState) -> void:
	var lock: int = int(state.resources.get(RESOURCE_BLUFF_LOCK, 0))
	if lock > 0:
		state.resources[RESOURCE_BLUFF_LOCK] = lock - 1


func submit_boss_proposal(
	state: MatchState,
	proposal: ProposalRecord,
	game_module: Object,
	rule_engine: RuleEngine = null,
) -> ProposalRecord:
	# Proposal Track never mutates MatchState; Engine verifies truth immediately.
	var target: Dictionary = proposal.truth_target
	var check_type: String = str(target.get("type", ""))
	if check_type == "action":
		var action_dict: Dictionary = target.get("action", {})
		var actor: String = str(action_dict.get("actor_id", ""))
		var candidates: Array = game_module.call("generate_candidates", state, actor)
		if rule_engine != null:
			candidates = rule_engine.call("transform_candidates", state, candidates)
		action_dict["candidates"] = candidates
		var res: ChaosResult = game_module.call("validate_base_action", state, action_dict)
		if res.ok and rule_engine != null:
			res = rule_engine.call("validate_action", state, action_dict)
		proposal.is_truthful = res.ok
		proposal.verdict_reason = "Action is legal." if res.ok else "; ".join(res.diagnostics)
	elif check_type == "rule_active":
		var rule_id: String = str(target.get("rule_id", ""))
		var claimed_active: bool = bool(target.get("expected_active", true))
		var actually_active: bool = false
		if rule_engine != null:
			for inst: RuleInstance in rule_engine.get_effective_rules(state):
				if inst.definition_id == rule_id:
					actually_active = true
					break
		proposal.is_truthful = (claimed_active == actually_active)
		proposal.verdict_reason = (
			"Claim matches Engine ruleset."
			if proposal.is_truthful
			else "Rule state contradicts Boss claim."
		)
	else:
		proposal.is_truthful = bool(target.get("is_truthful", false))
		proposal.verdict_reason = str(target.get("reason", "Verified by Rule Engine."))
	return proposal


func resolve_proposal(
	state: MatchState,
	proposal: ProposalRecord,
	player_challenged: bool,
	rule_engine: RuleEngine = null,
) -> Dictionary:
	var tokens: int = get_tokens(state)
	if not player_challenged:
		proposal.status = (
			ChaosEnums.ProposalStatus.ACCEPTED
			if proposal.is_truthful
			else ChaosEnums.ProposalStatus.REJECTED
		)
		return {
			"challenge_result": ChaosEnums.ChallengeResult.NONE,
			"tokens": tokens,
			"proposal_status": proposal.status,
			"fine_print_stolen": false,
		}

	if tokens < 1:
		return {
			"challenge_result": ChaosEnums.ChallengeResult.NONE,
			"error_code": ErrorCodes.PERMISSION_DENIED,
			"tokens": tokens,
			"proposal_status": proposal.status,
			"fine_print_stolen": false,
		}

	if not proposal.is_truthful:
		# Challenge SUCCESS: refund 1 + reward +1 (cap 5), lock bluff, steal Fine Print!
		var new_tokens: int = mini(tokens + 1, MAX_TOKENS)
		state.resources[RESOURCE_TOKENS] = new_tokens
		state.resources[RESOURCE_BLUFF_LOCK] = BLUFF_LOCK_TURNS
		proposal.status = ChaosEnums.ProposalStatus.REJECTED
		var stolen: bool = false
		if not proposal.fine_print_rule_id.is_empty():
			if rule_engine != null:
				rule_engine.reveal_rule(state, proposal.fine_print_rule_id)
			stolen = _steal_fine_print(state, proposal.fine_print_rule_id)
		return {
			"challenge_result": ChaosEnums.ChallengeResult.SUCCESS,
			"tokens": new_tokens,
			"proposal_status": proposal.status,
			"fine_print_stolen": stolen,
		}

	# Challenge FAILURE: deduct 1 token, no turn lost
	var reduced: int = tokens - 1
	state.resources[RESOURCE_TOKENS] = reduced
	proposal.status = ChaosEnums.ProposalStatus.ACCEPTED
	return {
		"challenge_result": ChaosEnums.ChallengeResult.FAILURE,
		"tokens": reduced,
		"proposal_status": proposal.status,
		"fine_print_stolen": false,
	}


func _steal_fine_print(state: MatchState, rule_id: String) -> bool:
	for i: int in range(state.active_rules.size()):
		var entry: Dictionary = state.active_rules[i]
		if str(entry.get("definition_id", "")) == rule_id:
			var rdata: Dictionary = entry.get("runtime_data", {})
			rdata["stolen_by_player"] = true
			rdata["clause_hidden"] = false
			entry["runtime_data"] = rdata
			state.active_rules[i] = entry
			return true
	return false
