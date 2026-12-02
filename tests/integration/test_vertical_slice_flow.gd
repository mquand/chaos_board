extends GutTest


func test_all_3_mvp_encounters_and_draft_perks_compose_cleanly() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)
	var rng := SeededRNG.new(2026)

	var perks: Array[String] = []
	for idx: int in [1, 2, 3]:
		var setup: Dictionary = MvpEncounters.create_match_setup(idx, perks, chess, engine, rng)
		var state: MatchState = setup["state"]
		assert_not_null(state)
		assert_true(chess.validate_state_invariants(state).ok)
		var cands: Array = engine.transform_candidates(
			state, chess.generate_candidates(state, ChessConstants.WHITE)
		)
		assert_gt(cands.size(), 0, "Match %d should have legal opening moves" % idx)
		if idx < 3:
			var opts: Array[Dictionary] = MvpEncounters.get_draft_options(idx)
			assert_eq(opts.size(), 2)
			perks.append(str(opts[0]["id"]))


func test_asset_catalog_loads_ui_board_boss_and_sfx() -> void:
	assert_not_null(AssetCatalog.get_piece_texture(ChessConstants.WHITE, ChessConstants.KING))
	assert_not_null(AssetCatalog.get_piece_texture(ChessConstants.BLACK, ChessConstants.PAWN))
	assert_not_null(AssetCatalog.get_board_texture("marker_legal_move"))
	assert_not_null(AssetCatalog.get_board_texture("tile_disappearing_warn"))
	assert_not_null(AssetCatalog.get_ui_texture("badge_active_rule"))
	assert_not_null(AssetCatalog.get_ui_texture("token_challenge"))
	assert_not_null(AssetCatalog.get_boss_portrait("neutral"))
	assert_not_null(AssetCatalog.get_boss_portrait("bluff"))
	assert_not_null(AssetCatalog.get_boss_portrait("caught"))
	assert_not_null(AssetCatalog.get_sfx("piece_move"))
	assert_not_null(AssetCatalog.get_sfx("challenge_trigger"))
