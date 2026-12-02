class_name ChessModule
extends RefCounted

const ACTION_MOVE: String = "move"


func get_metadata() -> Dictionary:
	return {
		"module_id": ChessConstants.MODULE_ID,
		"version": ChessConstants.MODULE_VERSION,
		"display_name": "Chess",
	}


func get_capabilities() -> Dictionary:
	return {
		"board_topology": "grid",
		"supports_capture": true,
		"supports_promotion": true,
		"supports_castling": true,
		"supports_en_passant": true,
	}


func create_initial_state(config: Dictionary = {}, _rng: SeededRNG = null) -> MatchState:
	var width: int = int(config.get("width", 8))
	var height: int = int(config.get("height", 8))
	var state := MatchState.new()
	state.match_id = str(config.get("match_id", "chess_match"))
	state.module_id = ChessConstants.MODULE_ID
	state.module_version = ChessConstants.MODULE_VERSION
	state.phase = ChaosEnums.MatchPhase.ACTION_WINDOW
	state.turn_index = 1
	state.current_actor = str(config.get("starting_actor", ChessConstants.WHITE))
	state.board = GridBoard.new(width, height)
	state.module_state = {
		"en_passant_target": [],
		"en_passant_victim_id": "",
		"halfmove_clock": 0,
		"position_history": {},
	}
	if config.has("custom_pieces"):
		var pieces: Array = config["custom_pieces"]
		for i: int in range(pieces.size()):
			var p: Dictionary = pieces[i]
			var side: String = str(p["side"])
			var u_type: String = str(p["type"])
			var pos: Vector2i = p["pos"]
			var uid: String = str(p.get("id", "%s_%s_%d" % [side, u_type, i]))
			var unit := Unit.new(uid, u_type, side, pos)
			unit.has_moved = bool(p.get("has_moved", false))
			state.units[uid] = unit
	else:
		_setup_standard_8x8(state)
	_record_position(state)
	return state


func _setup_standard_8x8(state: MatchState) -> void:
	var back_rank: Array[String] = [
		ChessConstants.ROOK,
		ChessConstants.KNIGHT,
		ChessConstants.BISHOP,
		ChessConstants.QUEEN,
		ChessConstants.KING,
		ChessConstants.BISHOP,
		ChessConstants.KNIGHT,
		ChessConstants.ROOK,
	]
	for x: int in range(8):
		var b_back := Unit.new(
			"b_%s_%d" % [back_rank[x], x], back_rank[x], ChessConstants.BLACK, Vector2i(x, 0)
		)
		state.units[b_back.id] = b_back
		var b_pawn := Unit.new(
			"b_pawn_%d" % x, ChessConstants.PAWN, ChessConstants.BLACK, Vector2i(x, 1)
		)
		state.units[b_pawn.id] = b_pawn
		var w_pawn := Unit.new(
			"w_pawn_%d" % x, ChessConstants.PAWN, ChessConstants.WHITE, Vector2i(x, 6)
		)
		state.units[w_pawn.id] = w_pawn
		var w_back := Unit.new(
			"w_%s_%d" % [back_rank[x], x], back_rank[x], ChessConstants.WHITE, Vector2i(x, 7)
		)
		state.units[w_back.id] = w_back


func generate_candidates(state: MatchState, actor: String) -> Array[Dictionary]:
	var pseudo: Array[Dictionary] = []
	var actor_units: Array[Unit] = state.get_units_for_controller(actor)
	for unit: Unit in actor_units:
		pseudo.append_array(_generate_unit_pseudo_moves(state, unit))
	var legal: Array[Dictionary] = []
	for cand: Dictionary in pseudo:
		if _is_move_king_safe(state, actor, cand):
			legal.append(cand)
	return legal


func validate_base_action(state: MatchState, action: Dictionary) -> ChaosResult:
	if str(action.get("action_type", "")) != ACTION_MOVE:
		return ChaosResult.failure(ErrorCodes.INVALID_ACTION, ["Unsupported action_type."])
	var actor: String = str(action.get("actor_id", ""))
	var payload: Dictionary = action.get("payload", {})
	if not payload.has("unit_id") or not payload.has("to"):
		return ChaosResult.failure(ErrorCodes.INVALID_ACTION, ["Missing unit_id or to."])
	var target_unit_id: String = str(payload["unit_id"])
	var target_to: Vector2i = _to_vec2i(payload["to"])
	var target_promo: String = str(payload.get("promotion", ""))
	var candidates: Array = (
		action
		. get(
			"candidates",
			generate_candidates(state, actor),
		)
	)
	var matched: Dictionary = {}
	for cand: Dictionary in candidates:
		if str(cand.get("unit_id", "")) != target_unit_id:
			continue
		if _to_vec2i(cand.get("to", Vector2i(-1, -1))) != target_to:
			continue
		if str(cand.get("promotion", "")) != target_promo:
			continue
		matched = cand
		break
	if matched.is_empty():
		return ChaosResult.failure(ErrorCodes.INVALID_ACTION, ["Move is not a legal candidate."])
	if not _is_move_king_safe(state, actor, matched):
		return ChaosResult.failure(ErrorCodes.INVALID_ACTION, ["Move leaves King in check."])
	action["resolved_candidate"] = matched
	return ChaosResult.success(matched)


func apply_base_action(staged: MatchState, action: Dictionary) -> Array[Dictionary]:
	var cand: Dictionary = action.get("resolved_candidate", {})
	if cand.is_empty():
		var payload: Dictionary = action.get("payload", {})
		cand = {
			"unit_id": str(payload.get("unit_id", "")),
			"from": (staged.units[str(payload.get("unit_id", ""))] as Unit).pos,
			"to": _to_vec2i(payload.get("to", Vector2i.ZERO)),
			"promotion": str(payload.get("promotion", "")),
		}
	var actor: String = str(action.get("actor_id", staged.current_actor))
	var unit: Unit = staged.units[str(cand["unit_id"])] as Unit
	var from_pos: Vector2i = unit.pos
	var to_pos: Vector2i = _to_vec2i(cand["to"])
	var events: Array[Dictionary] = []

	var is_pawn_move: bool = unit.unit_type == ChessConstants.PAWN
	var is_capture: bool = false

	# Handle capture (normal or en passant)
	var capture_id: String = str(cand.get("capture_unit_id", ""))
	if capture_id.is_empty():
		var occupant: Unit = staged.get_unit_at(to_pos)
		if occupant != null and occupant.controller_id != actor:
			capture_id = occupant.id
	if not capture_id.is_empty() and staged.units.has(capture_id):
		var captured: Unit = staged.units[capture_id] as Unit
		staged.units.erase(capture_id)
		is_capture = true
		(
			events
			. append(
				{
					"type": "unit_captured",
					"payload":
					{
						"captured_id": capture_id,
						"captured_type": captured.unit_type,
						"by_unit_id": unit.id,
						"at": [to_pos.x, to_pos.y],
					},
				}
			)
		)

	# Move primary unit
	unit.pos = to_pos
	unit.has_moved = true

	# Handle castling rook movement
	var rook_id: String = str(cand.get("castling_rook_id", ""))
	if not rook_id.is_empty() and staged.units.has(rook_id):
		var rook: Unit = staged.units[rook_id] as Unit
		rook.pos = _to_vec2i(cand["castling_rook_to"])
		rook.has_moved = true

	# Handle promotion
	var promo: String = str(cand.get("promotion", ""))
	if not promo.is_empty():
		unit.unit_type = promo
		(
			events
			. append(
				{
					"type": "unit_promoted",
					"payload": {"unit_id": unit.id, "new_type": promo},
				}
			)
		)

	# Update en passant target
	staged.module_state["en_passant_target"] = []
	staged.module_state["en_passant_victim_id"] = ""
	if is_pawn_move and abs(to_pos.y - from_pos.y) == 2:
		var ep_y: int = int((from_pos.y + to_pos.y) / 2.0)
		staged.module_state["en_passant_target"] = [to_pos.x, ep_y]
		staged.module_state["en_passant_victim_id"] = unit.id

	# Halfmove clock
	if is_pawn_move or is_capture:
		staged.module_state["halfmove_clock"] = 0
	else:
		staged.module_state["halfmove_clock"] = (
			int(staged.module_state.get("halfmove_clock", 0)) + 1
		)

	(
		events
		. append(
			{
				"type": "unit_moved",
				"payload":
				{
					"unit_id": unit.id,
					"actor": actor,
					"from": [from_pos.x, from_pos.y],
					"to": [to_pos.x, to_pos.y],
				},
			}
		)
	)

	# Advance turn
	if actor == ChessConstants.BLACK:
		staged.turn_index += 1
	staged.current_actor = ChessConstants.opponent(actor)
	_record_position(staged)
	return events


func validate_state_invariants(state: MatchState) -> ChaosResult:
	var white_kings: int = 0
	var black_kings: int = 0
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		if u.unit_type == ChessConstants.KING:
			if u.controller_id == ChessConstants.WHITE:
				white_kings += 1
			elif u.controller_id == ChessConstants.BLACK:
				black_kings += 1
	if white_kings != 1 or black_kings != 1:
		return (
			ChaosResult
			. failure(
				ErrorCodes.FINAL_VALIDATION_FAILED,
				["Each side must have exactly 1 King (W=%d, B=%d)" % [white_kings, black_kings]],
			)
		)
	var prev_actor: String = ChessConstants.opponent(state.current_actor)
	if is_in_check(state, prev_actor):
		return (
			ChaosResult
			. failure(
				ErrorCodes.FINAL_VALIDATION_FAILED,
				["Moving side %s left own King in check." % prev_actor],
			)
		)
	return ChaosResult.success()


func evaluate_objectives(state: MatchState) -> Dictionary:
	var side_to_move: String = state.current_actor
	var legal_moves: Array[Dictionary] = generate_candidates(state, side_to_move)
	if legal_moves.is_empty():
		if is_in_check(state, side_to_move):
			return {
				"ended": true,
				"winner_id": ChessConstants.opponent(side_to_move),
				"is_draw": false,
				"draw_reason": "",
			}
		return {
			"ended": true,
			"winner_id": "",
			"is_draw": true,
			"draw_reason": "stalemate",
		}
	if int(state.module_state.get("halfmove_clock", 0)) >= 100:
		return {
			"ended": true,
			"winner_id": "",
			"is_draw": true,
			"draw_reason": "fifty_move_rule",
		}
	var history: Dictionary = state.module_state.get("position_history", {})
	var sig: String = _position_signature(state)
	if int(history.get(sig, 0)) >= 3:
		return {
			"ended": true,
			"winner_id": "",
			"is_draw": true,
			"draw_reason": "threefold_repetition",
		}
	if _is_insufficient_material(state):
		return {
			"ended": true,
			"winner_id": "",
			"is_draw": true,
			"draw_reason": "insufficient_material",
		}
	return {"ended": false, "winner_id": "", "is_draw": false, "draw_reason": ""}


func is_in_check(state: MatchState, side: String) -> bool:
	var king_pos: Vector2i = _find_king_pos(state, side)
	if king_pos == Vector2i(-1, -1):
		return false
	return _is_square_attacked_by(state, king_pos, ChessConstants.opponent(side))


func _find_king_pos(state: MatchState, side: String) -> Vector2i:
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		if u.controller_id == side and u.unit_type == ChessConstants.KING:
			return u.pos
	return Vector2i(-1, -1)


func _is_move_king_safe(state: MatchState, actor: String, cand: Dictionary) -> bool:
	var sim: MatchState = state.duplicate_for_sim()
	apply_sim_move(sim, actor, cand)
	return not is_in_check(sim, actor)


func apply_sim_move(sim: MatchState, actor: String, cand: Dictionary) -> void:
	var unit: Unit = sim.units[str(cand["unit_id"])] as Unit
	var capture_id: String = str(cand.get("capture_unit_id", ""))
	if capture_id.is_empty():
		var occ: Unit = sim.get_unit_at(_to_vec2i(cand["to"]))
		if occ != null and occ.controller_id != actor:
			capture_id = occ.id
	if not capture_id.is_empty():
		sim.units.erase(capture_id)
	unit.pos = _to_vec2i(cand["to"])
	unit.has_moved = true
	var promo: String = str(cand.get("promotion", ""))
	if not promo.is_empty():
		unit.unit_type = promo
	var rook_id: String = str(cand.get("castling_rook_id", ""))
	if not rook_id.is_empty() and sim.units.has(rook_id):
		var rook: Unit = sim.units[rook_id] as Unit
		rook.pos = _to_vec2i(cand["castling_rook_to"])
		rook.has_moved = true
	sim.current_actor = ChessConstants.opponent(actor)


func _generate_unit_pseudo_moves(state: MatchState, unit: Unit) -> Array[Dictionary]:
	var moves: Array[Dictionary] = []
	match unit.unit_type:
		ChessConstants.PAWN:
			moves = _pawn_moves(state, unit)
		ChessConstants.KNIGHT:
			moves = _step_moves(
				state,
				unit,
				[
					Vector2i(1, 2),
					Vector2i(2, 1),
					Vector2i(2, -1),
					Vector2i(1, -2),
					Vector2i(-1, -2),
					Vector2i(-2, -1),
					Vector2i(-2, 1),
					Vector2i(-1, 2),
				]
			)
		ChessConstants.BISHOP:
			moves = _slide_moves(
				state,
				unit,
				[
					Vector2i(1, 1),
					Vector2i(1, -1),
					Vector2i(-1, 1),
					Vector2i(-1, -1),
				]
			)
		ChessConstants.ROOK:
			moves = _slide_moves(
				state,
				unit,
				[
					Vector2i(1, 0),
					Vector2i(-1, 0),
					Vector2i(0, 1),
					Vector2i(0, -1),
				]
			)
		ChessConstants.QUEEN:
			moves = _slide_moves(
				state,
				unit,
				[
					Vector2i(1, 1),
					Vector2i(1, -1),
					Vector2i(-1, 1),
					Vector2i(-1, -1),
					Vector2i(1, 0),
					Vector2i(-1, 0),
					Vector2i(0, 1),
					Vector2i(0, -1),
				]
			)
		ChessConstants.KING:
			moves = _king_moves(state, unit)
	return moves


func _pawn_moves(state: MatchState, unit: Unit) -> Array[Dictionary]:
	var moves: Array[Dictionary] = []
	var dir: int = -1 if unit.controller_id == ChessConstants.WHITE else 1
	var promo_rank: int = (
		0 if unit.controller_id == ChessConstants.WHITE else state.board.height - 1
	)
	var one_step: Vector2i = unit.pos + Vector2i(0, dir)
	if state.board.is_walkable(one_step) and state.get_unit_at(one_step) == null:
		_add_pawn_move_with_promo(moves, unit, one_step, promo_rank)
		var two_step: Vector2i = unit.pos + Vector2i(0, dir * 2)
		if (
			not unit.has_moved
			and state.board.is_walkable(two_step)
			and state.get_unit_at(two_step) == null
		):
			moves.append(_make_cand(unit, two_step))

	var ep_arr: Array = state.module_state.get("en_passant_target", [])
	var ep_pos := Vector2i(-1, -1)
	if ep_arr.size() == 2:
		ep_pos = Vector2i(int(ep_arr[0]), int(ep_arr[1]))
	for dx: int in [-1, 1]:
		var cap_pos: Vector2i = unit.pos + Vector2i(dx, dir)
		if not state.board.is_walkable(cap_pos):
			continue
		var occ: Unit = state.get_unit_at(cap_pos)
		if occ != null and occ.controller_id != unit.controller_id:
			_add_pawn_move_with_promo(moves, unit, cap_pos, promo_rank, occ.id)
		elif cap_pos == ep_pos:
			var victim_id: String = str(state.module_state.get("en_passant_victim_id", ""))
			if not victim_id.is_empty() and state.units.has(victim_id):
				var victim: Unit = state.units[victim_id] as Unit
				if victim.controller_id != unit.controller_id:
					var cand: Dictionary = _make_cand(unit, cap_pos, victim_id)
					moves.append(cand)
	return moves


func _add_pawn_move_with_promo(
	moves: Array[Dictionary],
	unit: Unit,
	to_pos: Vector2i,
	promo_rank: int,
	capture_id: String = "",
) -> void:
	if to_pos.y == promo_rank:
		for promo: String in ChessConstants.PROMOTION_TYPES:
			moves.append(_make_cand(unit, to_pos, capture_id, promo))
	else:
		moves.append(_make_cand(unit, to_pos, capture_id))


func _step_moves(
	state: MatchState,
	unit: Unit,
	offsets: Array[Vector2i],
) -> Array[Dictionary]:
	var moves: Array[Dictionary] = []
	for off: Vector2i in offsets:
		var target: Vector2i = unit.pos + off
		if not state.board.is_walkable(target):
			continue
		var occ: Unit = state.get_unit_at(target)
		if occ == null:
			moves.append(_make_cand(unit, target))
		elif occ.controller_id != unit.controller_id:
			moves.append(_make_cand(unit, target, occ.id))
	return moves


func _slide_moves(
	state: MatchState,
	unit: Unit,
	dirs: Array[Vector2i],
) -> Array[Dictionary]:
	var moves: Array[Dictionary] = []
	for dir: Vector2i in dirs:
		var cur: Vector2i = unit.pos + dir
		while state.board.is_walkable(cur):
			var occ: Unit = state.get_unit_at(cur)
			if occ == null:
				moves.append(_make_cand(unit, cur))
			else:
				if occ.controller_id != unit.controller_id:
					moves.append(_make_cand(unit, cur, occ.id))
				break
			cur += dir
	return moves


func _king_moves(state: MatchState, unit: Unit) -> Array[Dictionary]:
	var moves: Array[Dictionary] = _step_moves(
		state,
		unit,
		[
			Vector2i(1, 1),
			Vector2i(1, 0),
			Vector2i(1, -1),
			Vector2i(0, 1),
			Vector2i(0, -1),
			Vector2i(-1, 1),
			Vector2i(-1, 0),
			Vector2i(-1, -1),
		]
	)
	if state.board.width == 8 and not unit.has_moved and not is_in_check(state, unit.controller_id):
		var home_y: int = 7 if unit.controller_id == ChessConstants.WHITE else 0
		if unit.pos == Vector2i(4, home_y):
			_try_add_castle(state, unit, Vector2i(7, home_y), 1, moves)
			_try_add_castle(state, unit, Vector2i(0, home_y), -1, moves)
	return moves


func _try_add_castle(
	state: MatchState,
	king: Unit,
	rook_pos: Vector2i,
	dir_x: int,
	moves: Array[Dictionary],
) -> void:
	var rook: Unit = state.get_unit_at(rook_pos)
	if rook == null or rook.unit_type != ChessConstants.ROOK:
		return
	if rook.controller_id != king.controller_id or rook.has_moved:
		return
	var enemy: String = ChessConstants.opponent(king.controller_id)
	var x: int = king.pos.x + dir_x
	while x != rook_pos.x:
		var sq := Vector2i(x, king.pos.y)
		if not state.board.is_walkable(sq) or state.get_unit_at(sq) != null:
			return
		x += dir_x
	var step1 := Vector2i(king.pos.x + dir_x, king.pos.y)
	var step2 := Vector2i(king.pos.x + dir_x * 2, king.pos.y)
	if _is_square_attacked_by(state, step1, enemy) or _is_square_attacked_by(state, step2, enemy):
		return
	var cand: Dictionary = _make_cand(king, step2)
	cand["castling_rook_id"] = rook.id
	cand["castling_rook_to"] = Vector2i(king.pos.x + dir_x, king.pos.y)
	moves.append(cand)


func _is_square_attacked_by(state: MatchState, sq: Vector2i, attacker_side: String) -> bool:
	var attacker_units: Array[Unit] = state.get_units_for_controller(attacker_side)
	for u: Unit in attacker_units:
		if _unit_attacks_square(state, u, sq):
			return true
	return false


func _unit_attacks_square(state: MatchState, u: Unit, sq: Vector2i) -> bool:
	var diff: Vector2i = sq - u.pos
	var attacked: bool = false
	match u.unit_type:
		ChessConstants.PAWN:
			var dir: int = -1 if u.controller_id == ChessConstants.WHITE else 1
			attacked = diff.y == dir and abs(diff.x) == 1
		ChessConstants.KNIGHT:
			attacked = (
				(abs(diff.x) == 1 and abs(diff.y) == 2) or (abs(diff.x) == 2 and abs(diff.y) == 1)
			)
		ChessConstants.KING:
			attacked = abs(diff.x) <= 1 and abs(diff.y) <= 1 and diff != Vector2i.ZERO
		ChessConstants.BISHOP:
			attacked = (
				abs(diff.x) == abs(diff.y)
				and diff != Vector2i.ZERO
				and _clear_line(state, u.pos, sq)
			)
		ChessConstants.ROOK:
			attacked = (
				(diff.x == 0 or diff.y == 0)
				and diff != Vector2i.ZERO
				and _clear_line(state, u.pos, sq)
			)
		ChessConstants.QUEEN:
			var is_diag: bool = abs(diff.x) == abs(diff.y)
			var is_line: bool = diff.x == 0 or diff.y == 0
			attacked = (
				(is_diag or is_line) and diff != Vector2i.ZERO and _clear_line(state, u.pos, sq)
			)
	return attacked


func _clear_line(state: MatchState, from_pos: Vector2i, to_pos: Vector2i) -> bool:
	var step := Vector2i(signi(to_pos.x - from_pos.x), signi(to_pos.y - from_pos.y))
	var cur: Vector2i = from_pos + step
	while cur != to_pos:
		if not state.board.is_walkable(cur) or state.get_unit_at(cur) != null:
			return false
		cur += step
	return true


func _make_cand(
	unit: Unit,
	to_pos: Vector2i,
	capture_id: String = "",
	promotion: String = "",
) -> Dictionary:
	return {
		"unit_id": unit.id,
		"from": unit.pos,
		"to": to_pos,
		"capture_unit_id": capture_id,
		"promotion": promotion,
	}


func _to_vec2i(val: Variant) -> Vector2i:
	if val is Vector2i:
		return val as Vector2i
	if val is Array:
		var arr: Array = val
		if arr.size() >= 2:
			return Vector2i(int(arr[0]), int(arr[1]))
	return Vector2i(-1, -1)


func _position_signature(state: MatchState) -> String:
	var items: Array[String] = []
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		items.append("%s:%s:%d,%d" % [u.controller_id, u.unit_type, u.pos.x, u.pos.y])
	items.sort()
	var ep: Array = state.module_state.get("en_passant_target", [])
	return "%s|%s|%s" % [state.current_actor, str(ep), ";".join(items)]


func _record_position(state: MatchState) -> void:
	var history: Dictionary = state.module_state.get("position_history", {})
	var sig: String = _position_signature(state)
	history[sig] = int(history.get(sig, 0)) + 1
	state.module_state["position_history"] = history


func _is_insufficient_material(state: MatchState) -> bool:
	var minors: Array[Dictionary] = []
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		if u.unit_type == ChessConstants.KING:
			continue
		if u.unit_type in [ChessConstants.PAWN, ChessConstants.ROOK, ChessConstants.QUEEN]:
			return false
		minors.append({"type": u.unit_type, "color": (u.pos.x + u.pos.y) % 2})
	if minors.size() <= 1:
		return true
	if minors.size() == 2:
		if (
			str(minors[0]["type"]) == ChessConstants.BISHOP
			and str(minors[1]["type"]) == ChessConstants.BISHOP
		):
			return int(minors[0]["color"]) == int(minors[1]["color"])
	return false
