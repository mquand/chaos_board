class_name MatchState
extends RefCounted

var match_id: String = "match_01"
var module_id: String = ""
var module_version: String = "0.1.0"
var state_version: int = 0
var phase: int = ChaosEnums.MatchPhase.SETUP
var turn_index: int = 1
var current_actor: String = ""
var board: GridBoard = GridBoard.new(8, 8)
var units: Dictionary = {}
var active_rules: Array[Dictionary] = []
var hidden_rules: Array[Dictionary] = []
var discovery_state: Dictionary = {}
var resources: Dictionary = {}
var objectives: Array[Dictionary] = []
var winner_id: String = ""
var is_draw: bool = false
var draw_reason: String = ""
var module_state: Dictionary = {}
var rng_state: Dictionary = {}


func duplicate_deep() -> MatchState:
	var copy := MatchState.new()
	copy.match_id = match_id
	copy.module_id = module_id
	copy.module_version = module_version
	copy.state_version = state_version
	copy.phase = phase
	copy.turn_index = turn_index
	copy.current_actor = current_actor
	copy.board = board.duplicate_deep()
	copy.units = {}
	for uid: String in units.keys():
		var u: Unit = units[uid] as Unit
		copy.units[uid] = u.duplicate_deep()
	copy.active_rules = active_rules.duplicate(true)
	copy.hidden_rules = hidden_rules.duplicate(true)
	copy.discovery_state = discovery_state.duplicate(true)
	copy.resources = resources.duplicate(true)
	copy.objectives = objectives.duplicate(true)
	copy.winner_id = winner_id
	copy.is_draw = is_draw
	copy.draw_reason = draw_reason
	copy.module_state = module_state.duplicate(true)
	copy.rng_state = rng_state.duplicate(true)
	return copy


func duplicate_for_sim() -> MatchState:
	var copy := MatchState.new()
	copy.match_id = match_id
	copy.module_id = module_id
	copy.module_version = module_version
	copy.state_version = state_version
	copy.phase = phase
	copy.turn_index = turn_index
	copy.current_actor = current_actor
	# Read-only reference to board & rules during non-mutating search
	copy.board = board
	copy.units = {}
	for uid: String in units.keys():
		var u: Unit = units[uid] as Unit
		copy.units[uid] = u.duplicate_deep()
	copy.active_rules = active_rules
	copy.module_state = {
		"en_passant_target": module_state.get("en_passant_target", []),
		"en_passant_victim_id": module_state.get("en_passant_victim_id", ""),
		"halfmove_clock": module_state.get("halfmove_clock", 0),
	}
	return copy


func get_unit_at(pos: Vector2i) -> Unit:
	for uid: String in units.keys():
		var u: Unit = units[uid] as Unit
		if u.pos == pos:
			return u
	return null


func get_units_for_controller(actor_id: String) -> Array[Unit]:
	var out: Array[Unit] = []
	var keys: Array = units.keys()
	keys.sort()
	for uid: String in keys:
		var u: Unit = units[uid] as Unit
		if u.controller_id == actor_id:
			out.append(u)
	return out


func to_canonical_dict() -> Dictionary:
	var units_dict: Dictionary = {}
	for uid: String in units.keys():
		var u: Unit = units[uid] as Unit
		units_dict[uid] = u.to_dict()
	return {
		"match_id": match_id,
		"module_id": module_id,
		"module_version": module_version,
		"state_version": state_version,
		"phase": phase,
		"turn_index": turn_index,
		"current_actor": current_actor,
		"board": board.to_dict(),
		"units": units_dict,
		"active_rules": active_rules.duplicate(true),
		"hidden_rules": hidden_rules.duplicate(true),
		"discovery_state": discovery_state.duplicate(true),
		"resources": resources.duplicate(true),
		"objectives": objectives.duplicate(true),
		"winner_id": winner_id,
		"is_draw": is_draw,
		"draw_reason": draw_reason,
		"module_state": module_state.duplicate(true),
		"rng_state": rng_state.duplicate(true),
	}


func compute_hash() -> String:
	return StateHash.sha256_of_dict(to_canonical_dict())
