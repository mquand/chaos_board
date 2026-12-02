extends GutTest


func test_project_environment_ready() -> void:
	assert_true(ProjectSettings.has_setting("application/config/name"))
	assert_eq(ProjectSettings.get_setting("application/config/name"), "CHAOS BOARD")
