class_name EventBus
extends RefCounted

signal event_published(event: GameEvent)

var _history: Array[GameEvent] = []
var _next_sequence: int = 1


func publish_committed(events: Array[GameEvent]) -> void:
	for ev: GameEvent in events:
		ev.sequence = _next_sequence
		_next_sequence += 1
		ev.event_id = "%s:%d:%s" % [ev.match_id, ev.sequence, ev.event_type]
		_history.append(ev)
		event_published.emit(ev)


func get_history() -> Array[GameEvent]:
	return _history.duplicate()


func clear_history() -> void:
	_history.clear()
	_next_sequence = 1
