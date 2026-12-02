extends GutTest


func test_invalid_move_rejected_without_state_change_or_events() -> void:
	var chess := ChessModule.new()
	var state: MatchState = chess.create_initial_state()
	var bus := EventBus.new()
	var coord := TransactionCoordinator.new(bus)
	var initial_hash: String = state.compute_hash()

	var bad_req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "w_rook_0", "to": Vector2i(0, 4)},
			state.state_version,
		)
	)
	var out: Dictionary = coord.execute_action(state, bad_req, chess)
	var res: ActionResult = out["result"]
	var returned_state: MatchState = out["state"]

	assert_eq(res.status, ChaosEnums.ActionStatus.REJECTED)
	assert_eq(res.reason_code, ErrorCodes.INVALID_ACTION)
	assert_eq(returned_state.state_version, 0)
	assert_eq(returned_state.compute_hash(), initial_hash)
	assert_eq(bus.get_history().size(), 0)


func test_stale_state_version_rejected() -> void:
	var chess := ChessModule.new()
	var state: MatchState = chess.create_initial_state()
	state.state_version = 3
	var coord := TransactionCoordinator.new()

	var stale_req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "w_pawn_4", "to": Vector2i(4, 4)},
			1,
		)
	)
	var out: Dictionary = coord.execute_action(state, stale_req, chess)
	var res: ActionResult = out["result"]
	assert_eq(res.status, ChaosEnums.ActionStatus.REJECTED)
	assert_eq(res.reason_code, ErrorCodes.STALE_STATE)


func test_post_effect_failure_aborts_atomically_and_emits_no_events() -> void:
	var chess := ChessModule.new()
	var state: MatchState = chess.create_initial_state()
	var bus := EventBus.new()
	var coord := TransactionCoordinator.new(bus)
	var before_hash: String = state.compute_hash()

	# Effect handler deletes white king, violating post-effect invariants
	coord.set_effect_handler(
		func(staged: MatchState, _eff: Dictionary, _eq: EffectQueue) -> ChaosResult:
			staged.units.erase("w_king_4")
			return ChaosResult.success()
	)

	var req := (
		ActionRequest
		. new(
			ChessConstants.WHITE,
			ChessModule.ACTION_MOVE,
			{"unit_id": "w_pawn_4", "to": Vector2i(4, 4)},
			state.state_version,
		)
	)
	var out: Dictionary = coord.execute_action(state, req, chess, null, [{"type": "bad_effect"}])
	var res: ActionResult = out["result"]
	var after_state: MatchState = out["state"]

	assert_eq(res.status, ChaosEnums.ActionStatus.ABORTED)
	assert_eq(res.reason_code, ErrorCodes.FINAL_VALIDATION_FAILED)
	assert_eq(after_state.compute_hash(), before_hash)
	assert_true(after_state.units.has("w_king_4"))
	assert_eq(bus.get_history().size(), 0)


func test_effect_queue_depth_guard_prevents_infinite_loop() -> void:
	var eq := EffectQueue.new()
	for depth: int in range(EffectQueue.MAX_CHAIN_DEPTH):
		var res: ChaosResult = eq.enqueue({"type": "ping"}, depth)
		assert_true(res.ok)
	var over_res: ChaosResult = eq.enqueue({"type": "ping"}, EffectQueue.MAX_CHAIN_DEPTH)
	assert_false(over_res.ok)
	assert_eq(over_res.error_code, ErrorCodes.TRANSACTION_ABORTED)
