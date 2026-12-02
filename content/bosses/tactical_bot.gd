class_name TacticalBot
extends RefCounted

const PIECE_VALUES: Dictionary = {
	ChessConstants.PAWN: 100,
	ChessConstants.KNIGHT: 320,
	ChessConstants.BISHOP: 330,
	ChessConstants.ROOK: 500,
	ChessConstants.QUEEN: 900,
	ChessConstants.KING: 20000,
}


func choose_action(
	state: MatchState,
	actor: String,
	game_module: ChessModule,
	rule_engine: RuleEngine,
	rng: SeededRNG,
) -> ActionRequest:
	var candidates: Array = game_module.generate_candidates(state, actor)
	if rule_engine != null:
		candidates = rule_engine.transform_candidates(state, candidates)
	if candidates.is_empty():
		return null

	var best_score: int = -9999999
	var best_cands: Array[Dictionary] = []

	for cand: Dictionary in candidates:
		var score: int = _evaluate_2ply(state, actor, cand, game_module, rule_engine)
		if score > best_score:
			best_score = score
			best_cands = [cand]
		elif score == best_score:
			best_cands.append(cand)

	var idx: int = 0
	if best_cands.size() > 1:
		idx = rng.randi_range_domain(SeededRNG.DOMAIN_COMBAT, 0, best_cands.size() - 1)
	var chosen: Dictionary = best_cands[idx]
	return (
		ActionRequest
		. new(
			actor,
			ChessModule.ACTION_MOVE,
			{
				"unit_id": str(chosen["unit_id"]),
				"to": chosen["to"],
				"promotion": str(chosen.get("promotion", "")),
			},
			state.state_version,
			"",
			"bot",
		)
	)


func _evaluate_2ply(
	state: MatchState,
	actor: String,
	cand: Dictionary,
	game_module: ChessModule,
	rule_engine: RuleEngine,
) -> int:
	var sim: MatchState = state.duplicate_deep()
	var action_dict: Dictionary = {
		"action_type": ChessModule.ACTION_MOVE,
		"actor_id": actor,
		"payload":
		{
			"unit_id": str(cand["unit_id"]),
			"to": cand["to"],
			"promotion": str(cand.get("promotion", "")),
		},
		"resolved_candidate": cand,
	}
	game_module.apply_base_action(sim, action_dict)

	var obj: Dictionary = game_module.evaluate_objectives(sim)
	if bool(obj.get("ended", false)):
		if str(obj.get("winner_id", "")) == actor:
			return 100000
		return -50000 if not bool(obj.get("is_draw", false)) else 0

	var enemy: String = ChessConstants.opponent(actor)
	var enemy_moves: Array = game_module.generate_candidates(sim, enemy)
	if rule_engine != null:
		enemy_moves = rule_engine.transform_candidates(sim, enemy_moves)

	# 2-ply tactical check: assume opponent picks their strongest material reply
	var worst_score: int = _static_eval(sim, actor)
	if not enemy_moves.is_empty():
		worst_score = 9999999
		for reply: Dictionary in enemy_moves:
			var sim2: MatchState = sim.duplicate_deep()
			var reply_dict: Dictionary = {
				"action_type": ChessModule.ACTION_MOVE,
				"actor_id": enemy,
				"payload":
				{
					"unit_id": str(reply["unit_id"]),
					"to": reply["to"],
					"promotion": str(reply.get("promotion", "")),
				},
				"resolved_candidate": reply,
			}
			game_module.apply_base_action(sim2, reply_dict)
			var s: int = _static_eval(sim2, actor)
			if s < worst_score:
				worst_score = s
	return worst_score


func _static_eval(state: MatchState, actor: String) -> int:
	var score: int = 0
	var cx: float = (state.board.width - 1) * 0.5
	var cy: float = (state.board.height - 1) * 0.5
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		var val: int = int(PIECE_VALUES.get(u.unit_type, 100))
		var center_bonus: int = int(10.0 - (abs(u.pos.x - cx) + abs(u.pos.y - cy)) * 2.0)
		var hazard_penalty: int = 0
		if state.board.get_tile_state(u.pos) == ChaosEnums.TileState.DISAPPEARING_WARN:
			hazard_penalty = 40
		var total: int = val + center_bonus - hazard_penalty
		if u.controller_id == actor:
			score += total
		else:
			score -= total
	return score
