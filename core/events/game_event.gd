class_name GameEvent
extends RefCounted

var event_id: String = ""
var match_id: String = ""
var sequence: int = 0
var event_type: String = ""
var schema_version: String = "1.0.0"
var payload: Dictionary = {}
var correlation_id: String = ""


func _init(
	p_event_type: String = "",
	p_payload: Dictionary = {},
	p_match_id: String = "",
	p_sequence: int = 0,
	p_correlation_id: String = "",
) -> void:
	event_type = p_event_type
	payload = p_payload.duplicate(true)
	match_id = p_match_id
	sequence = p_sequence
	correlation_id = p_correlation_id
	event_id = "%s:%d:%s" % [match_id, sequence, event_type]


func to_dict() -> Dictionary:
	return {
		"event_id": event_id,
		"match_id": match_id,
		"sequence": sequence,
		"event_type": event_type,
		"schema_version": schema_version,
		"payload": payload.duplicate(true),
		"correlation_id": correlation_id,
	}
