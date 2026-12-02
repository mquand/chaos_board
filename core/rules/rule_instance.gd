class_name RuleInstance
extends RefCounted

var instance_id: String = ""
var definition_id: String = ""
var owner_id: String = ""
var lifecycle: int = ChaosEnums.RuleInstanceLifecycle.ACTIVE
var visibility: int = ChaosEnums.Visibility.PUBLIC
var priority: int = ChaosEnums.PRIORITY_CHAOS
var remaining_turns: int = -1
var trigger_count: int = 0
var registration_order: int = 0
var runtime_data: Dictionary = {}


func _init(
	p_instance_id: String = "",
	p_definition_id: String = "",
	p_owner_id: String = "",
	p_priority: int = ChaosEnums.PRIORITY_CHAOS,
	p_visibility: int = ChaosEnums.Visibility.PUBLIC,
	p_order: int = 0,
) -> void:
	instance_id = p_instance_id
	definition_id = p_definition_id
	owner_id = p_owner_id
	priority = p_priority
	visibility = p_visibility
	registration_order = p_order


func to_dict() -> Dictionary:
	return {
		"instance_id": instance_id,
		"definition_id": definition_id,
		"owner_id": owner_id,
		"lifecycle": lifecycle,
		"visibility": visibility,
		"priority": priority,
		"remaining_turns": remaining_turns,
		"trigger_count": trigger_count,
		"registration_order": registration_order,
		"runtime_data": runtime_data.duplicate(true),
	}


static func from_dict(data: Dictionary) -> RuleInstance:
	var inst := (
		RuleInstance
		. new(
			str(data.get("instance_id", "")),
			str(data.get("definition_id", "")),
			str(data.get("owner_id", "")),
			int(data.get("priority", ChaosEnums.PRIORITY_CHAOS)),
			int(data.get("visibility", ChaosEnums.Visibility.PUBLIC)),
			int(data.get("registration_order", 0)),
		)
	)
	inst.lifecycle = int(data.get("lifecycle", ChaosEnums.RuleInstanceLifecycle.ACTIVE))
	inst.remaining_turns = int(data.get("remaining_turns", -1))
	inst.trigger_count = int(data.get("trigger_count", 0))
	inst.runtime_data = (data.get("runtime_data", {}) as Dictionary).duplicate(true)
	return inst
