extends GutTest


func test_illegal_proposal_rejected_even_without_challenge() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)

	var state: MatchState = chess.create_initial_state()
	ChallengeManager.init_player_resources(state)
	var initial_hash: String = state.compute_hash()

	var cm := ChallengeManager.new()
	var prop := (
		ProposalRecord
		. new(
			"p1",
			BossRulebreaker.BOSS_ID,
			ProposalRecord.TYPE_ILLEGAL_ACTION,
			"My pawn jumps 4 squares!",
			{
				"type": "action",
				"action":
				{
					"action_type": ChessModule.ACTION_MOVE,
					"actor_id": ChessConstants.BLACK,
					"payload": {"unit_id": "b_pawn_0", "to": Vector2i(0, 5)},
				},
			},
		)
	)
	cm.submit_boss_proposal(state, prop, chess, engine)
	assert_false(prop.is_truthful)

	var res: Dictionary = cm.resolve_proposal(state, prop, false, engine)
	assert_eq(int(res["proposal_status"]), ChaosEnums.ProposalStatus.REJECTED)
	assert_eq(int(res["tokens"]), ChallengeManager.STARTING_TOKENS)
	assert_eq(state.compute_hash(), initial_hash, "Proposal Track must not mutate MatchState")


func test_challenge_fine_print_steals_benefit_and_locks_bluff() -> void:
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
	ChallengeManager.init_player_resources(state)
	(
		engine
		. attach_rule_to_state(
			state,
			ChaosRulesMVP.RULE_FINE_PRINT,
			BossRulebreaker.BOSS_ID,
			{"clause_hidden": true, "clause_text": "Pawns gain backward step if Boss is caught!"},
		)
	)

	var rng := SeededRNG.new(77)
	var boss := BossRulebreaker.new()
	var prop: ProposalRecord = boss.maybe_create_proposal(state, rng)
	assert_not_null(prop)

	var cm := ChallengeManager.new()
	cm.submit_boss_proposal(state, prop, chess, engine)
	var res: Dictionary = cm.resolve_proposal(state, prop, true, engine)

	assert_eq(int(res["challenge_result"]), ChaosEnums.ChallengeResult.SUCCESS)
	assert_eq(int(res["tokens"]), ChallengeManager.STARTING_TOKENS + 1)
	assert_true(bool(res["fine_print_stolen"]))
	assert_eq(int(state.resources[ChallengeManager.RESOURCE_BLUFF_LOCK]), 2)
	# While bluff-locked, Boss cannot emit a new proposal
	assert_null(boss.maybe_create_proposal(state, rng))

	# Stolen Fine Print grants White Pawn backward/sideways movement AND White King Knight-leap!
	var cands: Array = engine.transform_candidates(
		state, chess.generate_candidates(state, ChessConstants.WHITE)
	)
	var has_backward: bool = false
	var has_side: bool = false
	var has_king_leap: bool = false
	for c: Dictionary in cands:
		if str(c["unit_id"]) == "wp" and c["to"] == Vector2i(2, 4):
			has_backward = true
		elif str(c["unit_id"]) == "wp" and c["to"] == Vector2i(3, 3):
			has_side = true
		elif str(c["unit_id"]) == "wk" and c["to"] == Vector2i(3, 3):
			has_king_leap = true
	assert_true(has_backward)
	assert_true(has_side)
	assert_true(has_king_leap)


func test_tactical_bot_selects_legal_move_deterministically() -> void:
	var chess := ChessModule.new()
	var engine := RuleEngine.new()
	ChaosRulesMVP.register_all(engine)

	var state: MatchState = chess.create_initial_state()
	state.current_actor = ChessConstants.BLACK
	var bot := TacticalBot.new()

	var req1: ActionRequest = bot.choose_action(
		state, ChessConstants.BLACK, chess, engine, SeededRNG.new(123)
	)
	var req2: ActionRequest = bot.choose_action(
		state, ChessConstants.BLACK, chess, engine, SeededRNG.new(123)
	)
	assert_not_null(req1)
	assert_eq(req1.to_dict(), req2.to_dict())

	var coord := TransactionCoordinator.new()
	var out: Dictionary = coord.execute_action(state, req1, chess, engine)
	assert_eq((out["result"] as ActionResult).status, ChaosEnums.ActionStatus.COMMITTED)
