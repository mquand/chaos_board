extends GutTest


func test_rule_priority_and_deterministic_registration_tiebreak() -> void:
	var chess := ChessModule.new()
	var state: MatchState = chess.create_initial_state()
	var engine := RuleEngine.new()

	var d1 := RuleDefinition.new("rule.chaos.first", "First")
	d1.priority = ChaosEnums.PRIORITY_CHAOS
	var d2 := RuleDefinition.new("rule.chaos.second", "Second")
	d2.priority = ChaosEnums.PRIORITY_CHAOS
	var d3 := RuleDefinition.new("rule.system.high", "High")
	d3.priority = ChaosEnums.PRIORITY_SYSTEM

	engine.register_definition(d1)
	engine.register_definition(d2)
	engine.register_definition(d3)

	assert_true(engine.attach_rule_to_state(state, "rule.chaos.first").ok)
	assert_true(engine.attach_rule_to_state(state, "rule.chaos.second").ok)
	assert_true(engine.attach_rule_to_state(state, "rule.system.high").ok)

	var effective: Array[RuleInstance] = engine.get_effective_rules(state)
	assert_eq(effective.size(), 3)
	assert_eq(effective[0].definition_id, "rule.system.high")
	assert_eq(effective[1].definition_id, "rule.chaos.first")
	assert_eq(effective[2].definition_id, "rule.chaos.second")


func test_unique_stacking_rejects_duplicate_and_hidden_view_filters() -> void:
	var chess := ChessModule.new()
	var state: MatchState = chess.create_initial_state()
	var engine := RuleEngine.new()

	var hidden_def := RuleDefinition.new("rule.chaos.secret", "Secret Rule")
	hidden_def.visibility = ChaosEnums.Visibility.HIDDEN
	engine.register_definition(hidden_def)

	assert_true(engine.attach_rule_to_state(state, "rule.chaos.secret").ok)
	var dup_res: ChaosResult = engine.attach_rule_to_state(state, "rule.chaos.secret")
	assert_false(dup_res.ok)
	assert_eq(dup_res.error_code, ErrorCodes.RULE_CONFLICT)

	# Hidden rule must NOT leak into public view
	assert_eq(engine.get_public_rules_view(state).size(), 0)

	# Revealing exposes it cleanly
	assert_true(engine.reveal_rule(state, "rule.chaos.secret"))
	assert_eq(engine.get_public_rules_view(state).size(), 1)
