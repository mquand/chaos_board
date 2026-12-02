class_name ActionResult
extends RefCounted

var status: int = ChaosEnums.ActionStatus.REQUESTED
var reason_code: String = ErrorCodes.NONE
var diagnostics: Array[String] = []
var staged_effects: Array[Dictionary] = []
var state_version: int = 0
var state_hash: String = ""
var committed_events: Array[GameEvent] = []


static func committed(
	p_state_version: int,
	p_state_hash: String,
	p_events: Array[GameEvent] = [],
) -> ActionResult:
	var res := ActionResult.new()
	res.status = ChaosEnums.ActionStatus.COMMITTED
	res.state_version = p_state_version
	res.state_hash = p_state_hash
	res.committed_events = p_events.duplicate()
	return res


static func rejected(
	p_reason_code: String,
	p_diagnostics: Array[String] = [],
	p_state_version: int = 0,
) -> ActionResult:
	var res := ActionResult.new()
	res.status = ChaosEnums.ActionStatus.REJECTED
	res.reason_code = p_reason_code
	res.diagnostics = p_diagnostics.duplicate()
	res.state_version = p_state_version
	return res


static func aborted(
	p_reason_code: String,
	p_diagnostics: Array[String] = [],
	p_state_version: int = 0,
) -> ActionResult:
	var res := ActionResult.new()
	res.status = ChaosEnums.ActionStatus.ABORTED
	res.reason_code = p_reason_code
	res.diagnostics = p_diagnostics.duplicate()
	res.state_version = p_state_version
	return res
