class_name ChaosRulesMVP
extends RefCounted

const RULE_BACKWARD_PAWNS: String = "rule.chaos.chess.backward_pawns"
const RULE_DISAPPEARING_TILES: String = "rule.chaos.board.disappearing_tiles"
const RULE_FINE_PRINT: String = "rule.chaos.info.fine_print"
const RULE_AMALGAM_CORE: String = "rule.chaos.amalgam.core"

const EFFECT_TICK_DISAPPEARING_TILES: String = "effect.board.tick_disappearing_tiles"
const EFFECT_SPAWN_DISAPPEARING_TILE: String = "effect.board.spawn_disappearing_tile"


static func register_all(engine: RuleEngine) -> void:
	var bp_def := RuleDefinition.new(RULE_BACKWARD_PAWNS, "Backward Pawns")
	bp_def.description = (
		"Pawns may move 1 square backward onto an empty tile "
		+ "(no backward capture or promotion)."
	)
	bp_def.priority = ChaosEnums.PRIORITY_CHAOS
	engine.register_definition(bp_def, Callable(ChaosRulesMVP, "_transform_backward_pawns"))

	var dt_def := RuleDefinition.new(RULE_DISAPPEARING_TILES, "Disappearing Tiles")
	dt_def.description = (
		"Marked tiles count down each turn and collapse into Void " + "(Kings are protected)."
	)
	dt_def.priority = ChaosEnums.PRIORITY_CHAOS
	engine.register_definition(dt_def)

	var fp_def := RuleDefinition.new(RULE_FINE_PRINT, "Fine Print")
	fp_def.description = (
		"Public clause with a hidden exception. " + "Catch the Boss lying to steal the benefit!"
	)
	fp_def.priority = ChaosEnums.PRIORITY_CHAOS
	(
		engine
		. register_definition(
			fp_def,
			Callable(ChaosRulesMVP, "_transform_fine_print"),
			Callable(ChaosRulesMVP, "_validate_fine_print"),
		)
	)

	var am_def := RuleDefinition.new(RULE_AMALGAM_CORE, "Chaos Amalgam 6-in-1")
	am_def.description = (
		"Cannon & River + Shogi Drop + Go Surround + Caro Strike + Ludo Dice + 2-Star Merge."
	)
	am_def.priority = ChaosEnums.PRIORITY_BASE_VARIANT
	engine.register_definition(am_def, Callable(ChaosRulesMVP, "_transform_amalgam"))


static func _transform_amalgam(
	state: MatchState,
	_inst: RuleInstance,
	candidates: Array,
) -> Array:
	return ChaosAmalgamRules.transform_amalgam_candidates(state, candidates)


static func handle_effect(
	staged: MatchState,
	effect: Dictionary,
	_eq: EffectQueue,
) -> ChaosResult:
	var eff_type: String = str(effect.get("type", ""))
	if eff_type == EFFECT_TICK_DISAPPEARING_TILES:
		_tick_disappearing_tiles(staged)
	elif eff_type == EFFECT_SPAWN_DISAPPEARING_TILE:
		_spawn_disappearing_tile(staged, int(effect.get("countdown", 3)))
	return ChaosResult.success()


static func _transform_backward_pawns(
	state: MatchState,
	inst: RuleInstance,
	candidates: Array,
) -> Array:
	var out: Array = candidates.duplicate(true)
	var actor: String = state.current_actor
	if not inst.owner_id.is_empty() and inst.owner_id != actor:
		return out
	var back_dir: int = 1 if actor == ChessConstants.WHITE else -1
	var allow_side_step: bool = bool(inst.runtime_data.get("side_step", false))
	var dirs: Array[Vector2i] = [Vector2i(0, back_dir)]
	if allow_side_step:
		dirs.append(Vector2i(-1, 0))
		dirs.append(Vector2i(1, 0))
	for unit: Unit in state.get_units_for_controller(actor):
		if unit.unit_type != ChessConstants.PAWN:
			continue
		for d: Vector2i in dirs:
			var target: Vector2i = unit.pos + d
			if not state.board.is_walkable(target):
				continue
			if state.get_unit_at(target) != null:
				continue
			(
				out
				. append(
					{
						"unit_id": unit.id,
						"from": unit.pos,
						"to": target,
						"capture_unit_id": "",
						"promotion": "",
						"source_rule": RULE_BACKWARD_PAWNS,
					}
				)
			)
	return out


static func _transform_fine_print(
	state: MatchState,
	inst: RuleInstance,
	candidates: Array,
) -> Array:
	# Stolen Fine Print grants a genuine rule-breaking counter-exploit:
	# White Pawns gain Backward Step + Side-Step, and the White King gains Royal Knight Leap!
	var stolen: bool = bool(inst.runtime_data.get("stolen_by_player", false))
	if not stolen or state.current_actor != ChessConstants.WHITE:
		return candidates
	var out: Array = candidates.duplicate(true)
	var existing: Dictionary = {}
	for c: Dictionary in out:
		var k: String = "%s:%s" % [str(c.get("unit_id", "")), GridBoard.pos_key(c["to"])]
		existing[k] = true

	for unit: Unit in state.get_units_for_controller(ChessConstants.WHITE):
		if unit.unit_type == ChessConstants.PAWN:
			for step: Vector2i in [Vector2i(0, 1), Vector2i(-1, 0), Vector2i(1, 0)]:
				var target: Vector2i = unit.pos + step
				if not state.board.is_walkable(target) or state.get_unit_at(target) != null:
					continue
				var key: String = "%s:%s" % [unit.id, GridBoard.pos_key(target)]
				if existing.has(key):
					continue
				existing[key] = true
				out.append(
					{
						"unit_id": unit.id,
						"from": unit.pos,
						"to": target,
						"capture_unit_id": "",
						"promotion": "",
						"source_rule": RULE_FINE_PRINT,
					}
				)
		elif unit.unit_type == ChessConstants.KING:
			for jump: Vector2i in [
				Vector2i(-2, -1),
				Vector2i(-2, 1),
				Vector2i(-1, -2),
				Vector2i(-1, 2),
				Vector2i(1, -2),
				Vector2i(1, 2),
				Vector2i(2, -1),
				Vector2i(2, 1),
			]:
				var target: Vector2i = unit.pos + jump
				if not state.board.is_walkable(target):
					continue
				var occ: Unit = state.get_unit_at(target)
				if occ != null and occ.controller_id == ChessConstants.WHITE:
					continue
				var key: String = "%s:%s" % [unit.id, GridBoard.pos_key(target)]
				if existing.has(key):
					continue
				existing[key] = true
				out.append(
					{
						"unit_id": unit.id,
						"from": unit.pos,
						"to": target,
						"capture_unit_id": occ.id if occ != null else "",
						"promotion": "",
						"source_rule": RULE_FINE_PRINT,
					}
				)
	return out


static func _validate_fine_print(
	_state: MatchState,
	inst: RuleInstance,
	action: Dictionary,
) -> ChaosResult:
	# Hidden clause: when NOT stolen by player, if Boss tries to claim White can't capture on
	# center tiles, Engine still allows legal captures; if Fine Print has an active hidden
	# restriction tag (e.g. "block_rank"), validate deterministically here.
	var restrict_unit_id: String = str(inst.runtime_data.get("restricted_unit_id", ""))
	if not restrict_unit_id.is_empty():
		var payload: Dictionary = action.get("payload", {})
		if str(payload.get("unit_id", "")) == restrict_unit_id:
			return (
				ChaosResult
				. failure(
					ErrorCodes.INVALID_ACTION,
					["Blocked by Fine Print clause."],
				)
			)
	return ChaosResult.success()


static func _tick_disappearing_tiles(state: MatchState) -> void:
	var keys: Array = state.board.tiles.keys()
	keys.sort()
	for key: String in keys:
		var tile: Dictionary = state.board.tiles[key]
		if int(tile.get("state", 0)) != ChaosEnums.TileState.DISAPPEARING_WARN:
			continue
		var cd: int = int(tile.get("countdown", 0)) - 1
		var parts: PackedStringArray = key.split(",")
		var pos := Vector2i(int(parts[0]), int(parts[1]))
		if cd <= 0:
			var occupant: Unit = state.get_unit_at(pos)
			if occupant != null and occupant.unit_type == ChessConstants.KING:
				# King safety invariant: delay collapse when King occupies the tile
				state.board.set_tile(pos, ChaosEnums.TileState.DISAPPEARING_WARN, 1)
			else:
				if occupant != null:
					state.units.erase(occupant.id)
				state.board.set_tile(pos, ChaosEnums.TileState.VOID, 0)
		else:
			state.board.set_tile(pos, ChaosEnums.TileState.DISAPPEARING_WARN, cd)


static func _spawn_disappearing_tile(state: MatchState, countdown: int) -> void:
	var warn_count: int = 0
	var candidates: Array[Vector2i] = []
	var keys: Array = state.board.tiles.keys()
	keys.sort()
	for key: String in keys:
		var tile: Dictionary = state.board.tiles[key]
		var st: int = int(tile.get("state", 0))
		if st == ChaosEnums.TileState.DISAPPEARING_WARN:
			warn_count += 1
			continue
		if st != ChaosEnums.TileState.NORMAL:
			continue
		var parts: PackedStringArray = key.split(",")
		var pos := Vector2i(int(parts[0]), int(parts[1]))
		var occ: Unit = state.get_unit_at(pos)
		if occ != null and occ.unit_type == ChessConstants.KING:
			continue
		# Prefer contested inner tiles over back ranks
		if pos.y > 0 and pos.y < state.board.height - 1:
			candidates.append(pos)
	if warn_count >= 2 or candidates.is_empty():
		return
	var pick_idx: int = (state.turn_index * 7 + state.state_version * 3) % candidates.size()
	state.board.set_tile(
		candidates[pick_idx], ChaosEnums.TileState.DISAPPEARING_WARN, maxi(countdown, 2)
	)
