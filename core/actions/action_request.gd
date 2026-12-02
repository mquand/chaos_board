class_name ActionRequest
extends RefCounted

var action_id: String = ""
var actor_id: String = ""
var action_type: String = ""
var payload: Dictionary = {}
var source: String = "player"
var expected_state_version: int = 0
var correlation_id: String = ""


func _init(
	p_actor_id: String = "",
	p_action_type: String = "",
	p_payload: Dictionary = {},
	p_expected_state_version: int = 0,
	p_action_id: String = "",
	p_source: String = "player",
) -> void:
	actor_id = p_actor_id
	action_type = p_action_type
	payload = p_payload.duplicate(true)
	expected_state_version = p_expected_state_version
	action_id = p_action_id
	source = p_source


func to_dict() -> Dictionary:
	return {
		"action_id": action_id,
		"actor_id": actor_id,
		"action_type": action_type,
		"payload": payload.duplicate(true),
		"source": source,
		"expected_state_version": expected_state_version,
		"correlation_id": correlation_id,
	}
