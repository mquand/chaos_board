class_name ProposalRecord
extends RefCounted

const TYPE_CLAIM: String = "CLAIM"
const TYPE_ILLEGAL_ACTION: String = "ILLEGAL_ACTION"

var proposal_id: String = ""
var proposer_id: String = ""
var proposal_type: String = TYPE_CLAIM
var claim_text: String = ""
var tell_hint: String = ""
var truth_target: Dictionary = {}
var fine_print_rule_id: String = ""
var status: int = ChaosEnums.ProposalStatus.PENDING
var is_truthful: bool = false
var verdict_reason: String = ""


func _init(
	p_id: String = "",
	p_proposer: String = "boss.rulebreaker",
	p_type: String = TYPE_CLAIM,
	p_claim_text: String = "",
	p_truth_target: Dictionary = {},
) -> void:
	proposal_id = p_id
	proposer_id = p_proposer
	proposal_type = p_type
	claim_text = p_claim_text
	truth_target = p_truth_target.duplicate(true)
