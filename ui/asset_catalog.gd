class_name AssetCatalog
extends RefCounted

const PIECE_SET: String = "livius"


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
	var path: String = "res://assets/pieces/%s/%s%s.svg" % [PIECE_SET, s_prefix, t_code]
	return load(path) as Texture2D


static func get_board_texture(name: String) -> Texture2D:
	return load("res://assets/board/%s.svg" % name) as Texture2D


static func get_ui_texture(name: String) -> Texture2D:
	return load("res://assets/ui/%s.svg" % name) as Texture2D


static func get_key_art() -> Texture2D:
	return load("res://assets/ui/key_art_banner.jpg") as Texture2D


static func get_boss_portrait(mood: String) -> Texture2D:
	return load("res://assets/bosses/rulebreaker/portrait_%s.svg" % mood) as Texture2D


static func get_sfx(name: String) -> AudioStream:
	return load("res://assets/audio/sfx/%s.ogg" % name) as AudioStream
