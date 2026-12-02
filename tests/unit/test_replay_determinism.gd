extends GutTest


func test_same_seed_and_actions_produce_identical_hashes_and_replay_verifies() -> void:
	var chess := ChessModule.new()
	var rng := SeededRNG.new(4242)
	var initial_state: MatchState = chess.create_initial_state({}, rng)
	var initial_hash: String = initial_state.compute_hash()

	var replay := ReplayLog.new(
		ChessConstants.MODULE_ID, ChessConstants.MODULE_VERSION, 4242, initial_hash
	)
	var coord := TransactionCoordinator.new()
	var state: MatchState = initial_state.duplicate_deep()

	var moves: Array[Dictionary] = [
		{"actor": ChessConstants.WHITE, "unit": "w_pawn_4", "to": Vector2i(4, 4)},
		{"actor": ChessConstants.BLACK, "unit": "b_pawn_4", "to": Vector2i(4, 3)},
		{"actor": ChessConstants.WHITE, "unit": "w_knight_6", "to": Vector2i(5, 5)},
		{"actor": ChessConstants.BLACK, "unit": "b_knight_1", "to": Vector2i(2, 2)},
	]

	for m: Dictionary in moves:
		var ver_before: int = state.state_version
		var req := (
			ActionRequest
			. new(
				str(m["actor"]),
				ChessModule.ACTION_MOVE,
				{"unit_id": str(m["unit"]), "to": m["to"]},
				ver_before,
			)
		)
		var out: Dictionary = coord.execute_action(state, req, chess)
		var res: ActionResult = out["result"]
		assert_eq(res.status, ChaosEnums.ActionStatus.COMMITTED)
		replay.record_step(req, ver_before, res)
		state = out["state"]

	var verify_res: ChaosResult = replay.verify_replay(initial_state, chess)
	assert_true(verify_res.ok, "Replay verification should pass")
	var replayed_state: MatchState = verify_res.value as MatchState
	assert_eq(replayed_state.compute_hash(), state.compute_hash())


func test_seeded_rng_domain_separation_is_deterministic() -> void:
	var r1 := SeededRNG.new(999)
	var r2 := SeededRNG.new(999)
	assert_eq(
		r1.randi_range_domain(SeededRNG.DOMAIN_COMBAT, 1, 1000),
		r2.randi_range_domain(SeededRNG.DOMAIN_COMBAT, 1, 1000),
	)
	assert_eq(
		r1.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 1, 1000),
		r2.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 1, 1000),
	)
