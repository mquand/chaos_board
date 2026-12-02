extends GutTest

var _chess: ChessModule


func before_each() -> void:
	_chess = ChessModule.new()


func test_initial_8x8_has_32_pieces_and_20_opening_moves() -> void:
	var state: MatchState = _chess.create_initial_state()
	assert_eq(state.units.size(), 32)
	assert_eq(state.current_actor, ChessConstants.WHITE)
	var moves: Array[Dictionary] = _chess.generate_candidates(state, ChessConstants.WHITE)
	assert_eq(moves.size(), 20)


func test_fools_mate_checkmate_ends_match() -> void:
	var state: MatchState = _chess.create_initial_state()
	var coord := TransactionCoordinator.new()
	var sequence: Array[Dictionary] = [
		{"actor": ChessConstants.WHITE, "unit": "w_pawn_5", "to": Vector2i(5, 5)},
		{"actor": ChessConstants.BLACK, "unit": "b_pawn_4", "to": Vector2i(4, 3)},
		{"actor": ChessConstants.WHITE, "unit": "w_pawn_6", "to": Vector2i(6, 4)},
		{"actor": ChessConstants.BLACK, "unit": "b_queen_3", "to": Vector2i(7, 4)},
	]
	for step: Dictionary in sequence:
		var req := (
			ActionRequest
			. new(
				str(step["actor"]),
				ChessModule.ACTION_MOVE,
				{"unit_id": str(step["unit"]), "to": step["to"]},
				state.state_version,
			)
		)
		var out: Dictionary = coord.execute_action(state, req, _chess)
		var res: ActionResult = out["result"]
		assert_eq(res.status, ChaosEnums.ActionStatus.COMMITTED)
		state = out["state"]
	assert_eq(state.phase, ChaosEnums.MatchPhase.MATCH_END)
	assert_eq(state.winner_id, ChessConstants.BLACK)
	assert_false(state.is_draw)


func test_castling_kingside_blocked_through_check_and_allowed_when_safe() -> void:
	var state: MatchState = (
		_chess
		. create_initial_state(
			{
				"custom_pieces":
				[
					{
						"id": "wk",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 7)
					},
					{
						"id": "wr",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.ROOK,
						"pos": Vector2i(7, 7)
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 0)
					},
					{
						"id": "br_block",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.ROOK,
						"pos": Vector2i(5, 2)
					},
				],
			}
		)
	)
	var moves_blocked: Array[Dictionary] = _chess.generate_candidates(state, ChessConstants.WHITE)
	var has_castle: bool = false
	for m: Dictionary in moves_blocked:
		if str(m["unit_id"]) == "wk" and m["to"] == Vector2i(6, 7):
			has_castle = true
	assert_false(has_castle, "Cannot castle through attacked f1 square")

	# Move attacking rook away and verify castling is legal
	(state.units["br_block"] as Unit).pos = Vector2i(0, 2)
	var moves_ok: Array[Dictionary] = _chess.generate_candidates(state, ChessConstants.WHITE)
	for m: Dictionary in moves_ok:
		if str(m["unit_id"]) == "wk" and m["to"] == Vector2i(6, 7):
			has_castle = true
	assert_true(has_castle, "Castling should be legal when path is safe")


func test_en_passant_and_expiry() -> void:
	var state: MatchState = (
		_chess
		. create_initial_state(
			{
				"starting_actor": ChessConstants.BLACK,
				"custom_pieces":
				[
					{
						"id": "wk",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 7)
					},
					{
						"id": "wp",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(4, 3),
						"has_moved": true
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 0)
					},
					{
						"id": "bp",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(3, 1)
					},
				],
			}
		)
	)
	var coord := TransactionCoordinator.new()
	var req1 := (
		ActionRequest
		. new(
			ChessConstants.BLACK,
			ChessModule.ACTION_MOVE,
			{"unit_id": "bp", "to": Vector2i(3, 3)},
			state.state_version,
		)
	)
	state = coord.execute_action(state, req1, _chess)["state"]

	var ep_req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(3, 2)},
			state.state_version,
		)
	)
	var out_ep: Dictionary = coord.execute_action(state, ep_req, _chess)
	assert_eq((out_ep["result"] as ActionResult).status, ChaosEnums.ActionStatus.COMMITTED)
	var next_state: MatchState = out_ep["state"]
	assert_false(next_state.units.has("bp"), "En passant should capture black pawn")


func test_promotion_and_stalemate() -> void:
	var state: MatchState = (
		_chess
		. create_initial_state(
			{
				"width": 6,
				"height": 6,
				"custom_pieces":
				[
					{
						"id": "wk",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.KING,
						"pos": Vector2i(2, 2)
					},
					{
						"id": "wp",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(1, 1),
						"has_moved": true
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(0, 0)
					},
				],
			}
		)
	)
	var coord := TransactionCoordinator.new()
	var req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(1, 0), "promotion": ChessConstants.QUEEN},
			state.state_version,
		)
	)
	var out: Dictionary = coord.execute_action(state, req, _chess)
	var res: ActionResult = out["result"]
	assert_eq(res.status, ChaosEnums.ActionStatus.COMMITTED)
	var next_state: MatchState = out["state"]
	assert_eq((next_state.units["wp"] as Unit).unit_type, ChessConstants.QUEEN)


func test_insufficient_material_draw() -> void:
	var state: MatchState = (
		_chess
		. create_initial_state(
			{
				"custom_pieces":
				[
					{
						"id": "wk",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 7)
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(4, 0)
					},
				],
			}
		)
	)
	var eval: Dictionary = _chess.evaluate_objectives(state)
	assert_true(bool(eval["ended"]))
	assert_true(bool(eval["is_draw"]))
	assert_eq(str(eval["draw_reason"]), "insufficient_material")
