class_name EffectQueue
extends RefCounted

const MAX_CHAIN_DEPTH: int = 16
const MAX_TRIGGERS: int = 64

var _queue: Array[Dictionary] = []
var _trigger_count: int = 0


func clear() -> void:
	_queue.clear()
	_trigger_count = 0


func enqueue(effect: Dictionary, depth: int = 0) -> ChaosResult:
	if depth >= MAX_CHAIN_DEPTH:
		return (
			ChaosResult
			. failure(
				ErrorCodes.TRANSACTION_ABORTED,
				["Effect chain depth limit exceeded (%d)" % MAX_CHAIN_DEPTH],
			)
		)
	if _trigger_count >= MAX_TRIGGERS:
		return (
			ChaosResult
			. failure(
				ErrorCodes.TRANSACTION_ABORTED,
				["Effect trigger count limit exceeded (%d)" % MAX_TRIGGERS],
			)
		)
	var item: Dictionary = effect.duplicate(true)
	item["depth"] = depth
	_queue.append(item)
	_trigger_count += 1
	return ChaosResult.success()


func is_empty() -> bool:
	return _queue.is_empty()


func pop_next() -> Dictionary:
	if _queue.is_empty():
		return {}
	return _queue.pop_front()
