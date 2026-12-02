class_name ChaosAmalgamRules
extends RefCounted

const UNIT_CANNON: String = "cannon"

const RES_BENCH_W: String = "amalgam_bench_w"
const RES_BENCH_B: String = "amalgam_bench_b"
const RES_DICE_VAL: String = "amalgam_dice_val"
const RES_EXTRA_MOVES: String = "amalgam_extra_moves"
const RES_FREE_DROP: String = "amalgam_free_drop"
const RES_AUGMENTS: String = "amalgam_augments"
const RES_JOKERS: String = "amalgam_jokers"
const RES_CARO_COUNT: String = "amalgam_caro_strikes"
const RES_KING_SHIELD_W: String = "amalgam_king_shield_w"


static func init_state_resources(
	state: MatchState,
	augments: Array[String],
	jokers: Array[String],
	starting_bench_w: Array[String] = [],
) -> void:
	state.resources[RES_BENCH_W] = starting_bench_w.duplicate()
	state.resources[RES_BENCH_B] = []
	state.resources[RES_DICE_VAL] = 0
	state.resources[RES_EXTRA_MOVES] = 0
	state.resources[RES_FREE_DROP] = false
	state.resources[RES_AUGMENTS] = augments.duplicate()
	state.resources[RES_JOKERS] = jokers.duplicate()
	state.resources[RES_CARO_COUNT] = 0
	state.resources[RES_KING_SHIELD_W] = 1 if _has_king_2star(state) else 0


static func _has_king_2star(state: MatchState) -> bool:
	for u: Unit in state.get_units_for_controller(ChessConstants.WHITE):
		if u.unit_type == ChessConstants.KING and u.get_star_level() >= 2:
			return true
	return false


static func has_augment(state: MatchState, aug_id: String) -> bool:
	var arr: Array = state.resources.get(RES_AUGMENTS, [])
	return arr.has(aug_id)


static func has_joker(state: MatchState, joker_id: String) -> bool:
	var arr: Array = state.resources.get(RES_JOKERS, [])
	return arr.has(joker_id)


static func get_bench(state: MatchState, side: String) -> Array:
	var key: String = RES_BENCH_W if side == ChessConstants.WHITE else RES_BENCH_B
	if not state.resources.has(key):
		state.resources[key] = []
	return state.resources[key] as Array


static func add_to_bench(state: MatchState, side: String, unit_type: String) -> void:
	if unit_type == ChessConstants.KING or unit_type.is_empty():
		return
	var bench: Array = get_bench(state, side)
	if bench.size() < 8:
		bench.append(unit_type)


static func roll_ludo_dice(state: MatchState, actor: String, rng: SeededRNG) -> Dictionary:
	var has_loaded: bool = actor == ChessConstants.WHITE and has_augment(state, "aug.loaded_ludo")
	var min_val: int = 2 if has_loaded else 1
	var roll: int = rng.randi_range_domain(SeededRNG.DOMAIN_COMBAT, min_val, 6)
	if has_loaded:
		var bonus: float = rng.randf_domain(SeededRNG.DOMAIN_COMBAT)
		if bonus < 0.25:
			roll = 6
	state.resources[RES_DICE_VAL] = roll
	state.resources[RES_EXTRA_MOVES] = 1 if roll == 6 else 0
	state.resources[RES_FREE_DROP] = (roll == 2)
	var log_key: String = "DICE_EFFECT_%d" % roll
	var bonus_gold: int = 0
	var granted_tarot: bool = false
	if actor == ChessConstants.WHITE:
		if roll == 6 and has_joker(state, "joker.lucky_six"):
			bonus_gold += 3
			add_to_bench(state, ChessConstants.WHITE, ChessConstants.PAWN)
		elif roll == 5:
			granted_tarot = true
		elif roll == 4:
			_crack_enemy_tile(state)
		elif roll == 1:
			bonus_gold += 2
			var cur_tok: int = ChallengeManager.get_tokens(state)
			state.resources[ChallengeManager.RESOURCE_TOKENS] = mini(
				cur_tok + 1, ChallengeManager.MAX_TOKENS
			)
	return {
		"value": roll,
		"log_key": log_key,
		"bonus_gold": bonus_gold,
		"granted_tarot": granted_tarot,
	}


static func _crack_enemy_tile(state: MatchState) -> void:
	var keys: Array = state.units.keys()
	keys.sort()
	for uid: String in keys:
		var u: Unit = state.units[uid] as Unit
		if u.controller_id == ChessConstants.BLACK and u.unit_type != ChessConstants.KING:
			if state.board.get_tile_state(u.pos) == ChaosEnums.TileState.NORMAL:
				state.board.set_tile(u.pos, ChaosEnums.TileState.DISAPPEARING_WARN, 2)
				return


static func transform_amalgam_candidates(state: MatchState, base_cands: Array) -> Array:
	var out: Array = base_cands.duplicate(true)
	var existing: Dictionary = {}
	for c: Dictionary in out:
		var k: String = "%s:%s" % [str(c.get("unit_id", "")), GridBoard.pos_key(c["to"])]
		existing[k] = true

	var actor: String = state.current_actor
	var opp: String = ChessConstants.opponent(actor)
	var river_y: int = state.board.height / 2
	var is_vw: bool = has_joker(state, "joker.void_walker")
	var can_walk_void: bool = (actor == ChessConstants.WHITE and is_vw)

	for unit: Unit in state.get_units_for_controller(actor):
		var star: int = unit.get_star_level()
		if unit.unit_type == UNIT_CANNON:
			_add_cannon_moves(state, unit, opp, can_walk_void, existing, out)
		elif unit.unit_type == ChessConstants.PAWN:
			var crossed: bool = (
				(unit.pos.y < river_y)
				if actor == ChessConstants.WHITE
				else (unit.pos.y >= river_y)
			)
			if star >= 2:
				_add_star2_pawn_moves(state, unit, opp, can_walk_void, existing, out)
			elif crossed:
				_add_river_pawn_moves(state, unit, opp, can_walk_void, existing, out)
		elif unit.unit_type == ChessConstants.KING and star >= 2:
			_add_king_knight_moves(state, unit, opp, can_walk_void, existing, out)
	return out


static func _is_tile_passable(state: MatchState, pos: Vector2i, can_walk_void: bool) -> bool:
	if not state.board.is_in_bounds(pos):
		return false
	if can_walk_void:
		return true
	return state.board.is_walkable(pos)


static func _append_cand(
	unit: Unit,
	target: Vector2i,
	occ: Unit,
	source: String,
	existing: Dictionary,
	out: Array,
) -> void:
	var k: String = "%s:%s" % [unit.id, GridBoard.pos_key(target)]
	if existing.has(k):
		return
	existing[k] = true
	out.append(
		{
			"unit_id": unit.id,
			"from": unit.pos,
			"to": target,
			"capture_unit_id": occ.id if occ != null else "",
			"promotion": "",
			"source_rule": source,
		}
	)


static func _add_cannon_moves(
	state: MatchState,
	unit: Unit,
	opp: String,
	can_walk_void: bool,
	existing: Dictionary,
	out: Array,
) -> void:
	for dir: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		var screen_found: bool = false
		var cur: Vector2i = unit.pos + dir
		while state.board.is_in_bounds(cur):
			var occ: Unit = state.get_unit_at(cur)
			if not screen_found:
				if occ == null:
					if _is_tile_passable(state, cur, can_walk_void):
						_append_cand(unit, cur, null, "amalgam.cannon", existing, out)
				else:
					screen_found = true
			else:
				if occ != null:
					if occ.controller_id == opp and _is_tile_passable(state, cur, can_walk_void):
						_append_cand(unit, cur, occ, "amalgam.cannon", existing, out)
					break
			cur += dir


static func _add_river_pawn_moves(
	state: MatchState,
	unit: Unit,
	opp: String,
	can_walk_void: bool,
	existing: Dictionary,
	out: Array,
) -> void:
	for step: Vector2i in [Vector2i(-1, 0), Vector2i(1, 0)]:
		var target: Vector2i = unit.pos + step
		if not _is_tile_passable(state, target, can_walk_void):
			continue
		var occ: Unit = state.get_unit_at(target)
		if occ == null or occ.controller_id == opp:
			_append_cand(unit, target, occ, "amalgam.river_pawn", existing, out)


static func _add_star2_pawn_moves(
	state: MatchState,
	unit: Unit,
	opp: String,
	can_walk_void: bool,
	existing: Dictionary,
	out: Array,
) -> void:
	for dx: int in [-1, 0, 1]:
		for dy: int in [-1, 0, 1]:
			if dx == 0 and dy == 0:
				continue
			var target: Vector2i = unit.pos + Vector2i(dx, dy)
			if not _is_tile_passable(state, target, can_walk_void):
				continue
			var occ: Unit = state.get_unit_at(target)
			if occ == null or occ.controller_id == opp:
				_append_cand(unit, target, occ, "amalgam.star2_pawn", existing, out)


static func _add_king_knight_moves(
	state: MatchState,
	unit: Unit,
	opp: String,
	can_walk_void: bool,
	existing: Dictionary,
	out: Array,
) -> void:
	for j: Vector2i in [
		Vector2i(-2, -1),
		Vector2i(-2, 1),
		Vector2i(-1, -2),
		Vector2i(-1, 2),
		Vector2i(1, -2),
		Vector2i(1, 2),
		Vector2i(2, -1),
		Vector2i(2, 1),
	]:
		var target: Vector2i = unit.pos + j
		if not _is_tile_passable(state, target, can_walk_void):
			continue
		var occ: Unit = state.get_unit_at(target)
		if occ == null or occ.controller_id == opp:
			_append_cand(unit, target, occ, "amalgam.star2_king", existing, out)


static func apply_post_move_amalgam(
	state: MatchState,
	actor: String,
	moved_unit_id: String,
	from_pos: Vector2i,
	to_pos: Vector2i,
	captured_type: String,
) -> Dictionary:
	var summary: Dictionary = {
		"gold_earned": 0,
		"tokens_earned": 0,
		"go_captures": [],
		"caro_kills": [],
		"caro_win": false,
		"aoe_kills": [],
		"knockbacks": [],
		"evolved_cannon": false,
	}
	var opp: String = ChessConstants.opponent(actor)

	if not captured_type.is_empty():
		add_to_bench(state, actor, captured_type)
		if actor == ChessConstants.WHITE:
			if has_joker(state, "joker.golden_capture"):
				summary["gold_earned"] = int(summary["gold_earned"]) + 2
			if has_augment(state, "aug.shogi_trader"):
				summary["gold_earned"] = int(summary["gold_earned"]) + 2

	var moved: Unit = state.units.get(moved_unit_id, null) as Unit
	if moved != null:
		# Cannon Aug: Pawn crossing river transforms into Cannon
		var river_y: int = state.board.height / 2
		var crossed: bool = (
			(moved.pos.y < river_y)
			if actor == ChessConstants.WHITE
			else (moved.pos.y >= river_y)
		)
		if (
			actor == ChessConstants.WHITE
			and moved.unit_type == ChessConstants.PAWN
			and crossed
			and has_augment(state, "aug.cannon_barrage")
		):
			moved.unit_type = UNIT_CANNON
			summary["evolved_cannon"] = true

		# Knight 2-star knockback OR Ludo dice == 3 knockback on capture
		var dice_val: int = int(state.resources.get(RES_DICE_VAL, 0))
		if moved.unit_type == ChessConstants.KNIGHT and moved.get_star_level() >= 2:
			_apply_radial_knockback(state, actor, moved.pos, summary)
		elif dice_val == 3 and not captured_type.is_empty():
			var dx: int = clampi(to_pos.x - from_pos.x, -1, 1)
			var dy: int = clampi(to_pos.y - from_pos.y, -1, 1)
			var dir := Vector2i(dx, dy)
			_knockback_at(state, actor, to_pos + dir, dir, summary)

		# Cannon 2-star AOE blast on capture
		var is_c2: bool = moved.unit_type == UNIT_CANNON and moved.get_star_level() >= 2
		if is_c2 and not captured_type.is_empty():
			for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var adj: Unit = state.get_unit_at(to_pos + d)
				var is_victim: bool = adj != null and adj.controller_id == opp
				if is_victim and adj.unit_type != ChessConstants.KING:
					add_to_bench(state, actor, adj.unit_type)
					(summary["aoe_kills"] as Array).append(adj.id)
					state.units.erase(adj.id)

	_resolve_go_captures(state, actor, summary)
	_resolve_caro_lines(state, actor, summary)
	return summary


static func _apply_radial_knockback(
	state: MatchState,
	actor: String,
	center: Vector2i,
	summary: Dictionary,
) -> void:
	for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		_knockback_at(state, actor, center + d, d, summary)


static func _knockback_at(
	state: MatchState,
	actor: String,
	pos: Vector2i,
	dir: Vector2i,
	summary: Dictionary,
) -> void:
	var u: Unit = state.get_unit_at(pos)
	if u == null or u.controller_id == actor or u.unit_type == ChessConstants.KING:
		return
	var dest: Vector2i = pos + dir
	var oob: bool = not state.board.is_in_bounds(dest)
	var is_void: bool = state.board.get_tile_state(dest) == ChaosEnums.TileState.VOID
	if oob or is_void:
		add_to_bench(state, actor, u.unit_type)
		(summary["knockbacks"] as Array).append(u.id)
		state.units.erase(u.id)
	elif state.get_unit_at(dest) == null:
		u.pos = dest
		(summary["knockbacks"] as Array).append(u.id)


static func _resolve_go_captures(state: MatchState, actor: String, summary: Dictionary) -> void:
	var opp: String = ChessConstants.opponent(actor)
	var to_erase: Array[String] = []
	var keys: Array = state.units.keys()
	keys.sort()
	for uid: String in keys:
		var u: Unit = state.units[uid] as Unit
		if u.controller_id != opp or u.unit_type == ChessConstants.KING:
			continue
		if u.get_star_level() >= 2 and (
			u.unit_type == ChessConstants.ROOK
			or u.unit_type == ChessConstants.QUEEN
			or u.unit_type == ChessConstants.BISHOP
		):
			continue
		var blocked_all: bool = true
		var touching_actor: bool = false
		for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var adj_pos: Vector2i = u.pos + d
			if not state.board.is_in_bounds(adj_pos):
				continue
			if state.board.get_tile_state(adj_pos) == ChaosEnums.TileState.VOID:
				continue
			var adj_u: Unit = state.get_unit_at(adj_pos)
			if adj_u == null:
				blocked_all = false
				break
			if adj_u.controller_id == actor:
				touching_actor = true
		if blocked_all and touching_actor:
			to_erase.append(uid)

	for uid: String in to_erase:
		if not state.units.has(uid):
			continue
		var victim: Unit = state.units[uid] as Unit
		add_to_bench(state, actor, victim.unit_type)
		(summary["go_captures"] as Array).append(uid)
		state.units.erase(uid)
		if actor == ChessConstants.WHITE and has_joker(state, "joker.go_master"):
			summary["tokens_earned"] = int(summary["tokens_earned"]) + 1


static func _resolve_caro_lines(state: MatchState, actor: String, summary: Dictionary) -> void:
	var has_c3: bool = actor == ChessConstants.WHITE and has_augment(state, "aug.caro_three")
	var strike_len: int = 3 if has_c3 else 4
	var win_len: int = strike_len + 1
	var max_line: int = _max_contiguous_line(state, actor)
	if max_line >= win_len:
		summary["caro_win"] = true
		state.phase = ChaosEnums.MatchPhase.MATCH_END
		state.winner_id = actor
		return

	var prev_strikes: int = int(state.resources.get(RES_CARO_COUNT, 0))
	if max_line >= strike_len and prev_strikes < 2:
		state.resources[RES_CARO_COUNT] = prev_strikes + 1
		var opp: String = ChessConstants.opponent(actor)
		var best_victim: Unit = null
		var keys: Array = state.units.keys()
		keys.sort()
		for uid: String in keys:
			var u: Unit = state.units[uid] as Unit
			if u.controller_id == opp and u.unit_type != ChessConstants.KING:
				best_victim = u
				break
		if best_victim != null:
			add_to_bench(state, actor, best_victim.unit_type)
			(summary["caro_kills"] as Array).append(best_victim.id)
			state.units.erase(best_victim.id)
			if actor == ChessConstants.WHITE:
				summary["gold_earned"] = int(summary["gold_earned"]) + 2


static func _max_contiguous_line(state: MatchState, actor: String) -> int:
	var occupied: Dictionary = {}
	for u: Unit in state.get_units_for_controller(actor):
		occupied[GridBoard.pos_key(u.pos)] = true
	var best: int = 0
	var dirs: Array[Vector2i] = [
		Vector2i(1, 0),
		Vector2i(0, 1),
		Vector2i(1, 1),
		Vector2i(1, -1),
	]
	for u: Unit in state.get_units_for_controller(actor):
		for d: Vector2i in dirs:
			var count: int = 1
			var cur: Vector2i = u.pos + d
			while occupied.has(GridBoard.pos_key(cur)):
				count += 1
				cur += d
			if count > best:
				best = count
	return best


static func drop_from_bench(
	state: MatchState,
	actor: String,
	bench_idx: int,
	target_pos: Vector2i,
) -> Unit:
	var bench: Array = get_bench(state, actor)
	if bench_idx < 0 or bench_idx >= bench.size():
		return null
	if not state.board.is_walkable(target_pos) or state.get_unit_at(target_pos) != null:
		return null
	var u_type: String = str(bench[bench_idx])
	bench.remove_at(bench_idx)
	var new_id: String = "drop_%s_%d_%d" % [actor, state.turn_index, state.units.size()]
	var unit := Unit.new(new_id, u_type, actor, target_pos)
	unit.has_moved = true
	var is_trader: bool = actor == ChessConstants.WHITE and has_augment(state, "aug.shogi_trader")
	if u_type == ChessConstants.PAWN and is_trader:
		unit.set_star_level(2)
	state.units[new_id] = unit
	return unit


static func get_mergeable_types(state: MatchState, actor: String) -> Array[String]:
	var is_easy: bool = actor == ChessConstants.WHITE and has_augment(state, "aug.easy_star")
	var threshold: int = 2 if is_easy else 3
	var counts: Dictionary = {}
	for u: Unit in state.get_units_for_controller(actor):
		if u.get_star_level() == 1 and u.unit_type != ChessConstants.KING:
			counts[u.unit_type] = int(counts.get(u.unit_type, 0)) + 1
	for bt: Variant in get_bench(state, actor):
		var ut: String = str(bt)
		counts[ut] = int(counts.get(ut, 0)) + 1
	var out: Array[String] = []
	var keys: Array = counts.keys()
	keys.sort()
	for k: String in keys:
		if int(counts[k]) >= threshold:
			out.append(k)
	return out


static func merge_star_up(state: MatchState, actor: String, unit_type: String) -> Unit:
	var is_easy: bool = actor == ChessConstants.WHITE and has_augment(state, "aug.easy_star")
	var threshold: int = 2 if is_easy else 3
	var on_board: Array[Unit] = []
	for u: Unit in state.get_units_for_controller(actor):
		if u.unit_type == unit_type and u.get_star_level() == 1:
			on_board.append(u)
	var bench: Array = get_bench(state, actor)
	var bench_indices: Array[int] = []
	for i: int in range(bench.size()):
		if str(bench[i]) == unit_type:
			bench_indices.append(i)
	if on_board.size() + bench_indices.size() < threshold:
		return null

	var target_unit: Unit = null
	var remaining: int = threshold
	if not on_board.is_empty():
		target_unit = on_board[0]
		target_unit.set_star_level(2)
		remaining -= 1
	# Consume from bench first so board presence stays intact
	bench_indices.reverse()
	for idx: int in bench_indices:
		if remaining <= 0:
			break
		bench.remove_at(idx)
		remaining -= 1
	var b_idx: int = 1
	while remaining > 0 and b_idx < on_board.size():
		state.units.erase(on_board[b_idx].id)
		b_idx += 1
		remaining -= 1
	if target_unit == null:
		# Spawn merged 2-star onto bench if all copies came from bench
		var empty_pos := _find_first_empty_back_tile(state, actor)
		if empty_pos != Vector2i(-1, -1):
			var new_id: String = "star2_%s_%d" % [unit_type, state.turn_index]
			target_unit = Unit.new(new_id, unit_type, actor, empty_pos)
			target_unit.set_star_level(2)
			state.units[new_id] = target_unit
	return target_unit


static func _find_first_empty_back_tile(state: MatchState, actor: String) -> Vector2i:
	var y: int = state.board.height - 1 if actor == ChessConstants.WHITE else 0
	for x: int in range(state.board.width):
		var pos := Vector2i(x, y)
		if state.board.is_walkable(pos) and state.get_unit_at(pos) == null:
			return pos
	return Vector2i(-1, -1)
