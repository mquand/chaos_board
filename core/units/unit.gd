class_name Unit
extends RefCounted

var id: String = ""
var unit_type: String = ""
var owner_id: String = ""
var controller_id: String = ""
var pos: Vector2i = Vector2i.ZERO
var has_moved: bool = false
var metadata: Dictionary = {}


func _init(
	p_id: String = "",
	p_unit_type: String = "",
	p_owner_id: String = "",
	p_pos: Vector2i = Vector2i.ZERO,
	p_controller_id: String = "",
) -> void:
	id = p_id
	unit_type = p_unit_type
	owner_id = p_owner_id
	controller_id = p_controller_id if not p_controller_id.is_empty() else p_owner_id
	pos = p_pos


func duplicate_deep() -> Unit:
	var copy := Unit.new(id, unit_type, owner_id, pos, controller_id)
	copy.has_moved = has_moved
	copy.metadata = metadata.duplicate(true)
	return copy


func get_star_level() -> int:
	return clampi(int(metadata.get("star", 1)), 1, 3)


func set_star_level(level: int) -> void:
	metadata["star"] = clampi(level, 1, 3)


func to_dict() -> Dictionary:
	return {
		"id": id,
		"unit_type": unit_type,
		"owner_id": owner_id,
		"controller_id": controller_id,
		"pos": [pos.x, pos.y],
		"has_moved": has_moved,
		"metadata": metadata.duplicate(true),
	}


static func from_dict(data: Dictionary) -> Unit:
	var p_arr: Array = data.get("pos", [0, 0])
	var unit := (
		Unit
		. new(
			str(data.get("id", "")),
			str(data.get("unit_type", "")),
			str(data.get("owner_id", "")),
			Vector2i(int(p_arr[0]), int(p_arr[1])),
			str(data.get("controller_id", "")),
		)
	)
	unit.has_moved = bool(data.get("has_moved", false))
	unit.metadata = (data.get("metadata", {}) as Dictionary).duplicate(true)
	return unit
