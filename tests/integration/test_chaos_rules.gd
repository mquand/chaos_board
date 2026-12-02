extends GutTest


func test_backward_pawns_allows_empty_backward_step_and_blocks_backward_capture() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)

	var state: MatchState = (
		chess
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
						"pos": Vector2i(4, 5)
					},
					{
						"id": "wp",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(2, 3),
						"has_moved": true
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(0, 0)
					},
					{
						"id": "bp_diag",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(1, 4)
					},
				],
			}
		)
	)
	engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_BACKWARD_PAWNS)

	var coord := TransactionCoordinator.new()
	var req_back := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(2, 4)},
			state.state_version,
		)
	)
	var out: Dictionary = coord.execute_action(state, req_back, chess, engine)
	assert_eq((out["result"] as ActionResult).status, ChaosEnums.ActionStatus.COMMITTED)

	# Backward diagonal capture must remain illegal
	var req_bad_cap := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(1, 4)},
			state.state_version,
		)
	)
	var out_bad: Dictionary = coord.execute_action(state, req_bad_cap, chess, engine)
	assert_eq((out_bad["result"] as ActionResult).status, ChaosEnums.ActionStatus.REJECTED)


func test_disappearing_tiles_collapse_and_protect_king() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)

	var state: MatchState = (
		chess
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
						"pos": Vector2i(2, 5)
					},
					{
						"id": "wp",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(0, 4)
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(3, 0)
					},
					{
						"id": "bp_doomed",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(2, 2)
					},
				],
			}
		)
	)
	state.board.set_tile(Vector2i(2, 2), ChaosEnums.TileState.DISAPPEARING_WARN, 1)
	state.board.set_tile(Vector2i(3, 0), ChaosEnums.TileState.DISAPPEARING_WARN, 1)

	var coord := TransactionCoordinator.new()
	coord.set_effect_handler(Callable(ChaosRulesMVP, "handle_effect"))

	var req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(0, 3)},
			state.state_version,
		)
	)
	var out: Dictionary = (
		coord
		. execute_action(
			state,
			req,
			chess,
			engine,
			[{"type": ChaosRulesMVP.EFFECT_TICK_DISAPPEARING_TILES}],
		)
	)
	assert_eq((out["result"] as ActionResult).status, ChaosEnums.ActionStatus.COMMITTED)
	var next_state: MatchState = out["state"]
	assert_eq(next_state.board.get_tile_state(Vector2i(2, 2)), ChaosEnums.TileState.VOID)
	assert_false(next_state.units.has("bp_doomed"))
	# King safety: tile (3,0) with Black King must NOT collapse
	assert_eq(
		next_state.board.get_tile_state(Vector2i(3, 0)),
		ChaosEnums.TileState.DISAPPEARING_WARN,
	)
	assert_true(next_state.units.has("bk"))


func test_worker_pawn_side_step_and_spawn_disappearing_tile() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)

	var state: MatchState = (
		chess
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
						"pos": Vector2i(4, 5)
					},
					{
						"id": "wp",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(2, 3),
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
	engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, "", {"side_step": true})

	var coord := TransactionCoordinator.new()
	coord.set_effect_handler(Callable(ChaosRulesMVP, "handle_effect"))
	var req_side := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "wp", "to": Vector2i(3, 3)},
			state.state_version,
		)
	)
	var out: Dictionary = (
		coord
		. execute_action(
			state,
			req_side,
			chess,
			engine,
			[{"type": ChaosRulesMVP.EFFECT_SPAWN_DISAPPEARING_TILE, "countdown": 3}],
		)
	)
	assert_eq((out["result"] as ActionResult).status, ChaosEnums.ActionStatus.COMMITTED)
	var next_state: MatchState = out["state"]
	assert_eq((next_state.units["wp"] as Unit).pos, Vector2i(3, 3))
	var warn_found: bool = false
	for tile: Dictionary in next_state.board.tiles.values():
		if int(tile.get("state", 0)) == ChaosEnums.TileState.DISAPPEARING_WARN:
			warn_found = true
			break
	assert_true(warn_found)
