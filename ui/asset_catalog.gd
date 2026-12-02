class_name AssetCatalog
extends RefCounted

const PIECE_SET: String = "livius"

static var _tex_cache: Dictionary = {}
static var _sfx_cache: Dictionary = {}


static func _load_tex(path: String) -> Texture2D:
	if not _tex_cache.has(path):
		_tex_cache[path] = load(path) as Texture2D
	return _tex_cache[path] as Texture2D


static func get_piece_texture(side: String, unit_type: String) -> Texture2D:
	var s_prefix: String = "w" if side == ChessConstants.WHITE else "b"
	var t_code: String = "p"
	match unit_type:
		ChessConstants.KING:
			t_code = "k"
		ChessConstants.QUEEN:
			t_code = "q"
		ChessConstants.ROOK:
			t_code = "r"
		ChessConstants.BISHOP:
			t_code = "b"
		ChessConstants.KNIGHT:
			t_code = "n"
		ChessConstants.PAWN:
			t_code = "p"
		"cannon":
			t_code = "c"
	return _load_tex("res://assets/pieces/%s/%s%s.svg" % [PIECE_SET, s_prefix, t_code])


static func get_board_texture(tex_name: String) -> Texture2D:
	return _load_tex("res://assets/board/%s.svg" % tex_name)


static func get_ui_texture(tex_name: String) -> Texture2D:
	return _load_tex("res://assets/ui/%s.svg" % tex_name)


static func get_key_art() -> Texture2D:
	return _load_tex("res://assets/ui/key_art_banner.jpg")


static func get_boss_portrait(mood: String) -> Texture2D:
	return _load_tex("res://assets/bosses/rulebreaker/portrait_%s.svg" % mood)


static func get_sfx(sfx_name: String) -> AudioStream:
	var path: String = "res://assets/audio/sfx/%s.ogg" % sfx_name
	if not _sfx_cache.has(path):
		_sfx_cache[path] = load(path) as AudioStream
	return _sfx_cache[path] as AudioStream
