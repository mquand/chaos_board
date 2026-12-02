class_name ChaosResult
extends RefCounted

var ok: bool = false
var error_code: String = ErrorCodes.NONE
var diagnostics: Array[String] = []
var value: Variant = null


static func success(val: Variant = null) -> ChaosResult:
	var res := ChaosResult.new()
	res.ok = true
	res.value = val
	return res


static func failure(code: String, messages: Array[String] = []) -> ChaosResult:
	var res := ChaosResult.new()
	res.ok = false
	res.error_code = code
	res.diagnostics = messages.duplicate()
	return res
