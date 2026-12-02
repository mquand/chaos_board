class_name RuleDefinition
extends RefCounted

var id: String = ""
var version: String = "1.0.0"
var display_name: String = ""
var description: String = ""
var tier: int = ChaosEnums.RuleTier.CHAOS
var priority: int = ChaosEnums.PRIORITY_CHAOS
var visibility: int = ChaosEnums.Visibility.PUBLIC
var duration_type: int = ChaosEnums.DurationType.PERMANENT
var stack_policy: int = ChaosEnums.StackPolicy.UNIQUE
var conflict_policy: int = ChaosEnums.ConflictPolicy.OVERRIDE_BY_PRIORITY
var max_triggers: int = -1
var compatible_games: Array[String] = [ChessConstants.MODULE_ID]
var metadata: Dictionary = {}


func _init(p_id: String = "", p_display_name: String = "") -> void:
	id = p_id
	display_name = p_display_name
