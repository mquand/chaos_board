extends GutTest


func test_cannon_and_river_pawn_and_go_surround_capture() -> void:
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
						"pos": Vector2i(0, 5),
					},
					{
						"id": "wc",
						"side": ChessConstants.WHITE,
						"type": ChaosAmalgamRules.UNIT_CANNON,
						"pos": Vector2i(2, 5),
					},
					{
						"id": "wp_screen",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(2, 2),
						"has_moved": true,
					},
					{
						"id": "wp_l",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(4, 2),
						"has_moved": true,
					},
					{
						"id": "wp_r",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(5, 3),
						"has_moved": true,
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(0, 0),
					},
					{
						"id": "br_target",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.ROOK,
						"pos": Vector2i(2, 0),
					},
					{
						"id": "bp_surrounded",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(5, 2),
					},
				],
			}
		)
	)
	engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_AMALGAM_CORE)
	ChaosAmalgamRules.init_state_resources(state, [], [])

	var cands: Array = engine.transform_candidates(
		state, chess.generate_candidates(state, ChessConstants.WHITE)
	)
	var cannon_capture: bool = false
	var river_side: bool = false
	for c: Dictionary in cands:
		if str(c["unit_id"]) == "wc" and c["to"] == Vector2i(2, 0):
			cannon_capture = true
		if str(c["unit_id"]) == "wp_screen" and c["to"] == Vector2i(1, 2):
			river_side = true
	assert_true(cannon_capture, "Cannon should capture over screen wp_screen")
	assert_true(river_side, "Crossed Pawn should move sideways across river")

	# Surround bp_surrounded at (5,2) from top by dropping a white pawn at (5,1)
	ChaosAmalgamRules.add_to_bench(state, ChessConstants.WHITE, ChessConstants.PAWN)
	var dropped: Unit = ChaosAmalgamRules.drop_from_bench(
		state, ChessConstants.WHITE, 0, Vector2i(5, 1)
	)
	assert_not_null(dropped)
	var post: Dictionary = ChaosAmalgamRules.apply_post_move_amalgam(
		state, ChessConstants.WHITE, dropped.id, Vector2i(5, 1), Vector2i(5, 1), ""
	)
	assert_eq((post["go_captures"] as Array).size(), 1)
	assert_false(state.units.has("bp_surrounded"))
	assert_true(ChaosAmalgamRules.get_bench(state, ChessConstants.WHITE).has(ChessConstants.PAWN))


func test_caro_lightning_and_tft_star_up_merge() -> void:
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
						"pos": Vector2i(0, 5),
					},
					{
						"id": "wp1",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(1, 4),
					},
					{
						"id": "wp2",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(2, 4),
					},
					{
						"id": "wp3",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(3, 4),
					},
					{
						"id": "wp4",
						"side": ChessConstants.WHITE,
						"type": ChessConstants.PAWN,
						"pos": Vector2i(4, 4),
					},
					{
						"id": "bk",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KING,
						"pos": Vector2i(0, 0),
					},
					{
						"id": "bn_victim",
						"side": ChessConstants.BLACK,
						"type": ChessConstants.KNIGHT,
						"pos": Vector2i(5, 0),
					},
				],
			}
		)
	)
	engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_AMALGAM_CORE)
	ChaosAmalgamRules.init_state_resources(state, [], [])

	var post: Dictionary = ChaosAmalgamRules.apply_post_move_amalgam(
		state, ChessConstants.WHITE, "wp4", Vector2i(4, 4), Vector2i(4, 4), ""
	)
	assert_eq((post["caro_kills"] as Array).size(), 1)
	assert_false(state.units.has("bn_victim"))

	# Merge 3 white pawns into 2-star pawn
	var mergeables: Array[String] = ChaosAmalgamRules.get_mergeable_types(
		state, ChessConstants.WHITE
	)
	assert_true(mergeables.has(ChessConstants.PAWN))
	var star2: Unit = ChaosAmalgamRules.merge_star_up(
		state, ChessConstants.WHITE, ChessConstants.PAWN
	)
	assert_not_null(star2)
	assert_eq(star2.get_star_level(), 2)


func test_roguelite_shop_tarot_and_boss_cheat_revert() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)
	var rng := SeededRNG.new(99)
	var run := RogueliteRun.new()
	run.gold = 20

	var augs: Array[Dictionary] = run.roll_augment_choices(rng, 3)
	assert_eq(augs.size(), 3)
	run.augments.append(str(augs[0]["id"]))

	var offers: Array[Dictionary] = run.roll_shop_offers(rng)
	assert_gt(offers.size(), 0)
	assert_true(run.buy_offer(offers[0]))

	var setup: Dictionary = MvpEncounters.create_amalgam_match_setup(1, run, chess, engine, rng)
	var state: MatchState = setup["state"] as MatchState
	var before_hash: String = state.compute_hash()

	var boss := BossRulebreaker.new()
	var prop: ProposalRecord = boss.perform_amalgam_proposal(state, rng)
	assert_not_null(prop)
	assert_false(prop.is_truthful)
	BossRulebreaker.revert_amalgam_cheat(state, prop)
	assert_eq(state.compute_hash(), before_hash, "Reverting Boss cheat must restore board state")
