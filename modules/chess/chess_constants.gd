class_name ChessConstants
extends RefCounted

const MODULE_ID: String = "game.chess"
const MODULE_VERSION: String = "0.1.0"

const WHITE: String = "white"
const BLACK: String = "black"

const PAWN: String = "pawn"
const KNIGHT: String = "knight"
const BISHOP: String = "bishop"
const ROOK: String = "rook"
const QUEEN: String = "queen"
const KING: String = "king"

const PROMOTION_TYPES: Array[String] = [QUEEN, ROOK, BISHOP, KNIGHT]


static func opponent(side: String) -> String:
	return BLACK if side == WHITE else WHITE
