extends GutTest


func test_8x8_alpha_beta_bot_completes_quickly_and_deterministically() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)
	var rng := SeededRNG.new(2026)

	var setup: Dictionary = MvpEncounters.create_match_setup(3, [], chess, engine, rng)
	var state: MatchState = setup["state"]
	state.current_actor = ChessConstants.BLACK
	var bot := TacticalBot.new()

	var t0: int = Time.get_ticks_msec()
	var req1: ActionRequest = bot.choose_action(
		state, ChessConstants.BLACK, chess, engine, SeededRNG.new(99)
	)
	var elapsed_ms: int = Time.get_ticks_msec() - t0
	assert_not_null(req1)
	assert_lt(elapsed_ms, 2000, "8x8 Alpha-Beta 2-ply bot should finish well under 2s")

	var req2: ActionRequest = bot.choose_action(
		state, ChessConstants.BLACK, chess, engine, SeededRNG.new(99)
	)
	assert_eq(req1.to_dict(), req2.to_dict())


func test_asset_catalog_returns_cached_instances() -> void:
	var t1: Texture2D = AssetCatalog.get_piece_texture(ChessConstants.WHITE, ChessConstants.QUEEN)
	var t2: Texture2D = AssetCatalog.get_piece_texture(ChessConstants.WHITE, ChessConstants.QUEEN)
	assert_same(t1, t2)
