class_name GridBoard
extends RefCounted

var width: int = 8
var height: int = 8
var tiles: Dictionary = {}


func _init(p_width: int = 8, p_height: int = 8) -> void:
	width = p_width
	height = p_height
	tiles = {}
	for y: int in range(height):
		for x: int in range(width):
			var key: String = pos_key(Vector2i(x, y))
			tiles[key] = {
				"state": ChaosEnums.TileState.NORMAL,
				"countdown": -1,
				"metadata": {},
			}


static func pos_key(pos: Vector2i) -> String:
	return "%d,%d" % [pos.x, pos.y]


func is_in_bounds(pos: Vector2i) -> bool:
	return pos.x >= 0 and pos.x < width and pos.y >= 0 and pos.y < height


func get_tile_state(pos: Vector2i) -> int:
	if not is_in_bounds(pos):
		return ChaosEnums.TileState.VOID
	var key: String = pos_key(pos)
	if not tiles.has(key):
		return ChaosEnums.TileState.NORMAL
	return int(tiles[key].get("state", ChaosEnums.TileState.NORMAL))


func is_walkable(pos: Vector2i) -> bool:
	if not is_in_bounds(pos):
		return false
	return get_tile_state(pos) != ChaosEnums.TileState.VOID


func get_tile_countdown(pos: Vector2i) -> int:
	var key: String = pos_key(pos)
	if not tiles.has(key):
		return -1
	return int(tiles[key].get("countdown", -1))


func set_tile(
	pos: Vector2i,
	tile_state: int,
	countdown: int = -1,
	metadata: Dictionary = {},
) -> void:
	if not is_in_bounds(pos):
		return
	var key: String = pos_key(pos)
	tiles[key] = {
		"state": tile_state,
		"countdown": countdown,
		"metadata": metadata.duplicate(true),
	}


func duplicate_deep() -> GridBoard:
	var copy := GridBoard.new(width, height)
	copy.tiles = tiles.duplicate(true)
	return copy


func to_dict() -> Dictionary:
	return {
		"width": width,
		"height": height,
		"tiles": tiles.duplicate(true),
	}


static func from_dict(data: Dictionary) -> GridBoard:
	var w: int = int(data.get("width", 8))
	var h: int = int(data.get("height", 8))
	var board := GridBoard.new(w, h)
	board.tiles = (data.get("tiles", {}) as Dictionary).duplicate(true)
	return board
