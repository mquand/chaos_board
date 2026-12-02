class_name MvpEncounters
extends RefCounted

const PERK_BONUS_TOKENS: String = "perk.bonus_tokens"
const PERK_ANCHOR_CENTER: String = "perk.anchor_center"
const PERK_BACKWARD_MASTERY: String = "perk.backward_mastery"


static func create_match_setup(
	match_index: int,
	perks: Array[String],
	chess: ChessModule,
	engine: RuleEngine,
	rng: SeededRNG,
) -> Dictionary:
	var bonus_tokens: int = 2 if perks.has(PERK_BONUS_TOKENS) else 0
	var state: MatchState = null
	var title: String = ""
	var subtitle: String = ""

	if match_index == 1:
		title = "Match 1/3 — The Rulebreaker's Warmup (6x6)"
		subtitle = "Backward Pawns is active. Watch out for Boss bluffs!"
		state = (
			chess
			. create_initial_state(
				{
					"match_id": "mvp_match_1",
					"width": 6,
					"height": 6,
					"custom_pieces":
					[
						{
							"id": "wk",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KING,
							"pos": Vector2i(3, 5),
						},
						{
							"id": "wr",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.ROOK,
							"pos": Vector2i(0, 5),
						},
						{
							"id": "wn",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(4, 4),
						},
						{
							"id": "wp1",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 3),
							"has_moved": true,
						},
						{
							"id": "wp2",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 4),
						},
						{
							"id": "bk",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KING,
							"pos": Vector2i(2, 0),
						},
						{
							"id": "br",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.ROOK,
							"pos": Vector2i(5, 0),
						},
						{
							"id": "bn",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(1, 1),
						},
						{
							"id": "bp1",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 2),
							"has_moved": true,
						},
						{
							"id": "bp2",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(4, 1),
						},
					],
				},
				rng,
			)
		)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_BACKWARD_PAWNS)
	elif match_index == 2:
		title = "Match 2/3 — Collapsing Center & Fine Print (6x6)"
		subtitle = "Center tiles will collapse! Catch Fine Print lies to steal them."
		state = (
			chess
			. create_initial_state(
				{
					"match_id": "mvp_match_2",
					"width": 6,
					"height": 6,
					"custom_pieces":
					[
						{
							"id": "wk",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KING,
							"pos": Vector2i(2, 5),
						},
						{
							"id": "wq",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.QUEEN,
							"pos": Vector2i(1, 4),
						},
						{
							"id": "wn",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.KNIGHT,
							"pos": Vector2i(4, 4),
						},
						{
							"id": "wp1",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 3),
							"has_moved": true,
						},
						{
							"id": "wp2",
							"side": ChessConstants.WHITE,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 3),
							"has_moved": true,
						},
						{
							"id": "bk",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.KING,
							"pos": Vector2i(3, 0),
						},
						{
							"id": "bq",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.QUEEN,
							"pos": Vector2i(4, 1),
						},
						{
							"id": "bb",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.BISHOP,
							"pos": Vector2i(1, 1),
						},
						{
							"id": "bp1",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(2, 1),
						},
						{
							"id": "bp2",
							"side": ChessConstants.BLACK,
							"type": ChessConstants.PAWN,
							"pos": Vector2i(3, 2),
							"has_moved": true,
						},
					],
				},
				rng,
			)
		)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_DISAPPEARING_TILES)
		(
			engine
			. attach_rule_to_state(
				state,
				ChaosRulesMVP.RULE_FINE_PRINT,
				BossRulebreaker.BOSS_ID,
				{
					"clause_hidden": true,
					"clause_text": "White Pawns gain Backward Step when Boss is caught!",
				},
			)
		)
		if not perks.has(PERK_ANCHOR_CENTER):
			state.board.set_tile(Vector2i(2, 2), ChaosEnums.TileState.DISAPPEARING_WARN, 3)
		state.board.set_tile(Vector2i(3, 3), ChaosEnums.TileState.DISAPPEARING_WARN, 3)
	else:
		title = "Match 3/3 — Final Showdown: The Rulebreaker (8x8)"
		subtitle = "Full 8x8 Chess with all 3 Chaos Rules + your drafted perks!"
		state = chess.create_initial_state({"match_id": "mvp_match_3"}, rng)
		if perks.has(PERK_BACKWARD_MASTERY):
			engine.attach_rule_to_state(
				state, ChaosRulesMVP.RULE_BACKWARD_PAWNS, ChessConstants.WHITE
			)
		else:
			engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_BACKWARD_PAWNS)
		engine.attach_rule_to_state(state, ChaosRulesMVP.RULE_DISAPPEARING_TILES)
		(
			engine
			. attach_rule_to_state(
				state,
				ChaosRulesMVP.RULE_FINE_PRINT,
				BossRulebreaker.BOSS_ID,
				{
					"clause_hidden": true,
					"clause_text": "White Pawns gain Backward Step when Boss is caught!",
				},
			)
		)
		if not perks.has(PERK_ANCHOR_CENTER):
			state.board.set_tile(Vector2i(3, 3), ChaosEnums.TileState.DISAPPEARING_WARN, 4)
		state.board.set_tile(Vector2i(4, 4), ChaosEnums.TileState.DISAPPEARING_WARN, 4)

	ChallengeManager.init_player_resources(state, bonus_tokens)
	return {"state": state, "title": title, "subtitle": subtitle}


static func get_draft_options(after_match_index: int) -> Array[Dictionary]:
	if after_match_index == 1:
		return [
			{
				"id": PERK_BONUS_TOKENS,
				"title": "Token Reserve",
				"desc": "Start future matches with +2 Challenge Tokens.",
			},
			{
				"id": PERK_ANCHOR_CENTER,
				"title": "Board Anchor",
				"desc": "Protect a central contested tile from collapsing.",
			},
		]
	return [
		{
			"id": PERK_BACKWARD_MASTERY,
			"title": "Backward Mastery",
			"desc": "Only YOUR Pawns can move backward in the Final Match!",
		},
		{
			"id": PERK_BONUS_TOKENS,
			"title": "Extra Scrutiny",
			"desc": "Start the Final Match with +2 Challenge Tokens.",
		},
	]
