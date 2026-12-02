extends GutTest


func test_project_environment_ready() -> void:
	assert_true(ProjectSettings.has_setting("application/config/name"))
	assert_eq(ProjectSettings.get_setting("application/config/name"), "CHAOS BOARD")


func test_mvp_starter_assets_exist() -> void:
	var required_paths: Array[String] = [
		"res://assets/pieces/livius/wk.svg",
		"res://assets/pieces/livius/bk.svg",
		"res://assets/board/marker_legal_move.svg",
		"res://assets/board/marker_capture.svg",
		"res://assets/ui/badge_active_rule.svg",
		"res://assets/ui/badge_boss_claim.svg",
		"res://assets/ui/token_challenge.svg",
		"res://assets/bosses/rulebreaker/portrait_neutral.svg",
		"res://assets/audio/sfx/piece_move.ogg",
	]
	for path: String in required_paths:
		assert_true(ResourceLoader.exists(path), "Missing asset: " + path)
