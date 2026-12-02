class_name ReplayLog
extends RefCounted

var core_version: String = "0.1.0"
var module_id: String = ""
var module_version: String = ""
var initial_seed: int = 1
var initial_hash: String = ""
var entries: Array[Dictionary] = []


func _init(
	p_module_id: String = "",
	p_module_version: String = "0.1.0",
	p_initial_seed: int = 1,
	p_initial_hash: String = "",
) -> void:
	module_id = p_module_id
	module_version = p_module_version
	initial_seed = p_initial_seed
	initial_hash = p_initial_hash


func record_step(
	request: ActionRequest,
	version_before: int,
	result: ActionResult,
) -> void:
	(
		entries
		. append(
			{
				"request": request.to_dict(),
				"version_before": version_before,
				"version_after": result.state_version,
				"status": result.status,
				"reason_code": result.reason_code,
				"state_hash": result.state_hash,
			}
		)
	)


func verify_replay(
	initial_state: MatchState,
	game_module: Object,
	rule_engine: Object = null,
) -> ChaosResult:
	if initial_state.compute_hash() != initial_hash:
		return (
			ChaosResult
			. failure(
				ErrorCodes.SERIALIZATION_FAILED,
				["Initial state hash mismatch."],
			)
		)
	var state: MatchState = initial_state.duplicate_deep()
	var coordinator := TransactionCoordinator.new()
	for i: int in range(entries.size()):
		var entry: Dictionary = entries[i]
		if int(entry.get("status", -1)) != ChaosEnums.ActionStatus.COMMITTED:
			continue
		var req_dict: Dictionary = entry.get("request", {})
		var req := (
			ActionRequest
			. new(
				str(req_dict.get("actor_id", "")),
				str(req_dict.get("action_type", "")),
				req_dict.get("payload", {}),
				int(req_dict.get("expected_state_version", 0)),
				str(req_dict.get("action_id", "")),
				str(req_dict.get("source", "player")),
			)
		)
		var out: Dictionary = coordinator.execute_action(state, req, game_module, rule_engine)
		state = out["state"]
		var res: ActionResult = out["result"]
		if res.status != ChaosEnums.ActionStatus.COMMITTED:
			return (
				ChaosResult
				. failure(
					ErrorCodes.TRANSACTION_ABORTED,
					["Replay failed at step %d: %s" % [i, res.reason_code]],
				)
			)
		if res.state_hash != str(entry.get("state_hash", "")):
			return (
				ChaosResult
				. failure(
					ErrorCodes.SERIALIZATION_FAILED,
					["Replay hash divergence at step %d" % i],
				)
			)
	return ChaosResult.success(state)
