class_name TransactionCoordinator
extends RefCounted

var _event_bus: EventBus = null
var _effect_handler: Callable = Callable()


func _init(p_event_bus: EventBus = null) -> void:
	_event_bus = p_event_bus if p_event_bus != null else EventBus.new()


func set_effect_handler(handler: Callable) -> void:
	_effect_handler = handler


func get_event_bus() -> EventBus:
	return _event_bus


func execute_action(
	authoritative_state: MatchState,
	request: ActionRequest,
	game_module: Object,
	rule_engine: Object = null,
	pending_effects: Array[Dictionary] = [],
) -> Dictionary:
	# 1. Expected state version check
	if request.expected_state_version != authoritative_state.state_version:
		return {
			"state": authoritative_state,
			"result": ActionResult.rejected(
				ErrorCodes.STALE_STATE,
				[
					"Expected state version %d, got %d" % [
						authoritative_state.state_version,
						request.expected_state_version,
					]
				],
				authoritative_state.state_version,
			),
		}

	# 2. Permission check
	if authoritative_state.phase == ChaosEnums.MatchPhase.MATCH_END:
		return {
			"state": authoritative_state,
			"result": ActionResult.rejected(
				ErrorCodes.PERMISSION_DENIED,
				["Match has already ended."],
				authoritative_state.state_version,
			),
		}
	if request.actor_id != authoritative_state.current_actor:
		return {
			"state": authoritative_state,
			"result": ActionResult.rejected(
				ErrorCodes.PERMISSION_DENIED,
				["Not actor's turn: %s" % request.actor_id],
				authoritative_state.state_version,
			),
		}

	# 3. Candidate generation (Base Game)
	var base_candidates: Array = game_module.call(
		"generate_candidates",
		authoritative_state,
		request.actor_id,
	)

	# 4-6. Variant/Chaos transformations & conflict resolution
	var effective_candidates: Array = base_candidates
	if rule_engine != null:
		effective_candidates = rule_engine.call(
			"transform_candidates",
			authoritative_state,
			base_candidates,
		)

	# 7. Effective Ruleset Final Validation
	var action_dict: Dictionary = {
		"action_type": request.action_type,
		"actor_id": request.actor_id,
		"payload": request.payload,
		"candidates": effective_candidates,
	}
	var base_check: ChaosResult = game_module.call(
		"validate_base_action",
		authoritative_state,
		action_dict,
	)
	if not base_check.ok:
		return {
			"state": authoritative_state,
			"result": ActionResult.rejected(
				base_check.error_code,
				base_check.diagnostics,
				authoritative_state.state_version,
			),
		}
	if rule_engine != null:
		var rule_check: ChaosResult = rule_engine.call(
			"validate_action",
			authoritative_state,
			action_dict,
		)
		if not rule_check.ok:
			return {
				"state": authoritative_state,
				"result": ActionResult.rejected(
					rule_check.error_code,
					rule_check.diagnostics,
					authoritative_state.state_version,
				),
			}

	# 8. Transaction staging (deep copy)
	var staged: MatchState = authoritative_state.duplicate_deep()
	var staged_events_raw: Array = game_module.call("apply_base_action", staged, action_dict)

	# 9. Deterministic Effect Queue processing
	var eq := EffectQueue.new()
	for eff: Dictionary in pending_effects:
		var q_res: ChaosResult = eq.enqueue(eff, int(eff.get("depth", 0)))
		if not q_res.ok:
			return {
				"state": authoritative_state,
				"result": ActionResult.aborted(
					q_res.error_code,
					q_res.diagnostics,
					authoritative_state.state_version,
				),
			}
	while not eq.is_empty():
		var next_eff: Dictionary = eq.pop_next()
		if _effect_handler.is_valid():
			var eff_res: ChaosResult = _effect_handler.call(staged, next_eff, eq)
			if not eff_res.ok:
				return {
					"state": authoritative_state,
					"result": ActionResult.aborted(
						eff_res.error_code,
						eff_res.diagnostics,
						authoritative_state.state_version,
					),
				}

	# 10. Post-effect validation + Universal safety invariants
	var safety_res: ChaosResult = _validate_universal_safety(staged)
	if not safety_res.ok:
		return {
			"state": authoritative_state,
			"result": ActionResult.aborted(
				safety_res.error_code,
				safety_res.diagnostics,
				authoritative_state.state_version,
			),
		}
	var post_res: ChaosResult = game_module.call("validate_state_invariants", staged)
	if not post_res.ok:
		return {
			"state": authoritative_state,
			"result": ActionResult.aborted(
				post_res.error_code,
				post_res.diagnostics,
				authoritative_state.state_version,
			),
		}

	# 11. Objective check & atomic commit
	staged.state_version += 1
	var obj_eval: Dictionary = game_module.call("evaluate_objectives", staged)
	if bool(obj_eval.get("ended", false)):
		staged.phase = ChaosEnums.MatchPhase.MATCH_END
		staged.winner_id = str(obj_eval.get("winner_id", ""))
		staged.is_draw = bool(obj_eval.get("is_draw", false))
		staged.draw_reason = str(obj_eval.get("draw_reason", ""))
	else:
		staged.phase = ChaosEnums.MatchPhase.ACTION_WINDOW

	var new_hash: String = staged.compute_hash()
	var committed_events: Array[GameEvent] = []
	for ev_raw: Dictionary in staged_events_raw:
		committed_events.append(
			GameEvent.new(
				str(ev_raw.get("type", "action_committed")),
				ev_raw.get("payload", {}),
				staged.match_id,
				0,
				request.correlation_id,
			)
		)
	if staged.phase == ChaosEnums.MatchPhase.MATCH_END:
		committed_events.append(
			GameEvent.new(
				"match_ended",
				{
					"winner_id": staged.winner_id,
					"is_draw": staged.is_draw,
					"draw_reason": staged.draw_reason,
				},
				staged.match_id,
				0,
				request.correlation_id,
			)
		)

	# 12. Publish committed events ONLY after atomic commit
	_event_bus.publish_committed(committed_events)
	return {
		"state": staged,
		"result": ActionResult.committed(staged.state_version, new_hash, committed_events),
	}


func _validate_universal_safety(state: MatchState) -> ChaosResult:
	var occupied: Dictionary = {}
	for uid: String in state.units.keys():
		var u: Unit = state.units[uid] as Unit
		if not state.board.is_walkable(u.pos):
			return ChaosResult.failure(
				ErrorCodes.FINAL_VALIDATION_FAILED,
				["Unit %s on non-walkable tile %s" % [u.id, str(u.pos)]],
			)
		var key: String = GridBoard.pos_key(u.pos)
		if occupied.has(key):
			return ChaosResult.failure(
				ErrorCodes.FINAL_VALIDATION_FAILED,
				["Multiple units on square %s" % key],
			)
		occupied[key] = u.id
	return ChaosResult.success()
