class_name TacticalBot
extends RefCounted

const PIECE_VALUES: Dictionary = {
	ChessConstants.PAWN: 100,
	ChessConstants.KNIGHT: 320,
	ChessConstants.BISHOP: 330,
	ChessConstants.ROOK: 500,
	ChessConstants.QUEEN: 900,
	ChaosAmalgamRules.UNIT_CANNON: 450,
	ChessConstants.KING: 20000,
}


func choose_action_async(
	state: MatchState,
	actor: String,
	game_module: ChessModule,
	rule_engine: RuleEngine,
	rng: SeededRNG,
	on_complete: Callable,
) -> void:
	var snap: MatchState = state.duplicate_deep()
	WorkerThreadPool.add_task(
		func() -> void:
			var req: ActionRequest = choose_action(snap, actor, game_module, rule_engine, rng)
			on_complete.call_deferred(req)
	)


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

	candidates = _order_candidates(state, candidates)

	var best_score: int = -9999999
	var best_cands: Array[Dictionary] = []

	for cand: Dictionary in candidates:
		var score: int = _evaluate_2ply(state, actor, cand, game_module, rule_engine, best_score)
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


func _order_candidates(state: MatchState, candidates: Array) -> Array:
	var scored: Array[Dictionary] = []
	for c: Dictionary in candidates:
		var priority: int = 0
		var cap_id: String = str(c.get("capture_unit_id", ""))
		if not cap_id.is_empty() and state.units.has(cap_id):
			var cap_u: Unit = state.units[cap_id] as Unit
			priority += 1000 + int(PIECE_VALUES.get(cap_u.unit_type, 100))
		if not str(c.get("promotion", "")).is_empty():
			priority += 900
		scored.append({"cand": c, "p": priority})
	scored.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return int(a["p"]) > int(b["p"]))
	var ordered: Array = []
	for item: Dictionary in scored:
		ordered.append(item["cand"])
	return ordered


func _evaluate_2ply(
	state: MatchState,
	actor: String,
	cand: Dictionary,
	game_module: ChessModule,
	rule_engine: RuleEngine,
	alpha_cutoff: int,
) -> int:
	var sim: MatchState = state.duplicate_for_sim()
	game_module.apply_sim_move(sim, actor, cand)

	var enemy: String = ChessConstants.opponent(actor)
	var enemy_moves: Array = game_module.generate_candidates(sim, enemy)
	if rule_engine != null:
		enemy_moves = rule_engine.transform_candidates(sim, enemy_moves)

	if enemy_moves.is_empty():
		if game_module.is_in_check(sim, enemy):
			return 100000
		return 0

	enemy_moves = _order_candidates(sim, enemy_moves)

	# Alpha-Beta 2-ply: stop searching this branch as soon as opponent finds a reply
	# that scores worse than our current best_score (alpha_cutoff).
	var worst_score: int = 9999999
	for reply: Dictionary in enemy_moves:
		var sim2: MatchState = sim.duplicate_for_sim()
		game_module.apply_sim_move(sim2, enemy, reply)
		var s: int = _static_eval(sim2, actor)
		if s < worst_score:
			worst_score = s
		if worst_score < alpha_cutoff:
			break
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
