class_name RuleEngine
extends RefCounted

var _definitions: Dictionary = {}
var _candidate_transformers: Dictionary = {}
var _action_validators: Dictionary = {}
var _next_order: int = 1


func register_definition(
	def: RuleDefinition,
	candidate_transformer: Callable = Callable(),
	action_validator: Callable = Callable(),
) -> void:
	_definitions[def.id] = def
	if candidate_transformer.is_valid():
		_candidate_transformers[def.id] = candidate_transformer
	if action_validator.is_valid():
		_action_validators[def.id] = action_validator


func get_definition(def_id: String) -> RuleDefinition:
	return _definitions.get(def_id, null) as RuleDefinition


func attach_rule_to_state(
	state: MatchState,
	def_id: String,
	owner_id: String = "",
	runtime_data: Dictionary = {},
) -> ChaosResult:
	if not _definitions.has(def_id):
		return ChaosResult.failure(
			ErrorCodes.INVALID_CONTENT, ["Unknown rule definition: %s" % def_id]
		)
	var def: RuleDefinition = _definitions[def_id] as RuleDefinition
	if not def.compatible_games.has(state.module_id):
		return (
			ChaosResult
			. failure(
				ErrorCodes.RULE_CONFLICT,
				["Rule %s incompatible with %s" % [def_id, state.module_id]],
			)
		)

	# Enforce UNIQUE stacking policy
	if def.stack_policy == ChaosEnums.StackPolicy.UNIQUE:
		for existing: Dictionary in state.active_rules:
			if str(existing.get("definition_id", "")) == def_id:
				return (
					ChaosResult
					. failure(
						ErrorCodes.RULE_CONFLICT,
						["Rule %s is UNIQUE and already active." % def_id],
					)
				)

	var inst := (
		RuleInstance
		. new(
			"%s#%d" % [def_id, _next_order],
			def_id,
			owner_id,
			def.priority,
			def.visibility,
			_next_order,
		)
	)
	_next_order += 1
	inst.runtime_data = runtime_data.duplicate(true)
	state.active_rules.append(inst.to_dict())
	return ChaosResult.success(inst)


func get_effective_rules(state: MatchState) -> Array[RuleInstance]:
	var active: Array[RuleInstance] = []
	for raw: Dictionary in state.active_rules:
		var inst: RuleInstance = RuleInstance.from_dict(raw)
		if inst.lifecycle == ChaosEnums.RuleInstanceLifecycle.ACTIVE:
			active.append(inst)
	active.sort_custom(_sort_rules)
	return active


func transform_candidates(state: MatchState, base_candidates: Array) -> Array:
	var out: Array = base_candidates.duplicate(true)
	var rules: Array[RuleInstance] = get_effective_rules(state)
	for inst: RuleInstance in rules:
		if _candidate_transformers.has(inst.definition_id):
			var fn: Callable = _candidate_transformers[inst.definition_id]
			out = fn.call(state, inst, out)
	return out


func validate_action(state: MatchState, action: Dictionary) -> ChaosResult:
	var rules: Array[RuleInstance] = get_effective_rules(state)
	for inst: RuleInstance in rules:
		if _action_validators.has(inst.definition_id):
			var fn: Callable = _action_validators[inst.definition_id]
			var res: ChaosResult = fn.call(state, inst, action)
			if not res.ok:
				return res
	return ChaosResult.success()


func reveal_rule(state: MatchState, def_id: String) -> bool:
	var revealed: bool = false
	for i: int in range(state.active_rules.size()):
		var entry: Dictionary = state.active_rules[i]
		if str(entry.get("definition_id", "")) == def_id:
			if int(entry.get("visibility", 0)) == ChaosEnums.Visibility.HIDDEN:
				entry["visibility"] = ChaosEnums.Visibility.DISCOVERED
				revealed = true
			var rdata: Dictionary = entry.get("runtime_data", {})
			if bool(rdata.get("clause_hidden", false)):
				rdata["clause_hidden"] = false
				entry["runtime_data"] = rdata
				revealed = true
			state.active_rules[i] = entry
	return revealed


func get_public_rules_view(state: MatchState) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for inst: RuleInstance in get_effective_rules(state):
		if inst.visibility == ChaosEnums.Visibility.HIDDEN:
			continue
		var def: RuleDefinition = get_definition(inst.definition_id)
		var rdata: Dictionary = inst.runtime_data
		var hidden_clause: bool = bool(rdata.get("clause_hidden", false))
		(
			out
			. append(
				{
					"id": inst.definition_id,
					"display_name": def.display_name if def != null else inst.definition_id,
					"description": def.description if def != null else "",
					"visibility": inst.visibility,
					"stolen_by_player": bool(rdata.get("stolen_by_player", false)),
					"clause_revealed": not hidden_clause,
					"clause_text": "" if hidden_clause else str(rdata.get("clause_text", "")),
				}
			)
		)
	return out


func _sort_rules(a: RuleInstance, b: RuleInstance) -> bool:
	if a.priority != b.priority:
		return a.priority > b.priority
	return a.registration_order < b.registration_order
