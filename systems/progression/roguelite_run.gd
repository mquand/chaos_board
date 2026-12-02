class_name RogueliteRun
extends RefCounted

const AUGMENT_CATALOG: Array[Dictionary] = [
	{
		"id": "aug.caro_three",
		"tier": "GOLD",
		"name_key": "AUG_CARO_THREE_NAME",
		"desc_key": "AUG_CARO_THREE_DESC",
	},
	{
		"id": "aug.shogi_trader",
		"tier": "SILVER",
		"name_key": "AUG_SHOGI_TRADER_NAME",
		"desc_key": "AUG_SHOGI_TRADER_DESC",
	},
	{
		"id": "aug.loaded_ludo",
		"tier": "GOLD",
		"name_key": "AUG_LOADED_LUDO_NAME",
		"desc_key": "AUG_LOADED_LUDO_DESC",
	},
	{
		"id": "aug.tarot_echo",
		"tier": "PRISMATIC",
		"name_key": "AUG_TAROT_ECHO_NAME",
		"desc_key": "AUG_TAROT_ECHO_DESC",
	},
	{
		"id": "aug.easy_star",
		"tier": "PRISMATIC",
		"name_key": "AUG_EASY_STAR_NAME",
		"desc_key": "AUG_EASY_STAR_DESC",
	},
	{
		"id": "aug.cannon_barrage",
		"tier": "GOLD",
		"name_key": "AUG_CANNON_BARRAGE_NAME",
		"desc_key": "AUG_CANNON_BARRAGE_DESC",
	},
]

const JOKER_CATALOG: Array[Dictionary] = [
	{
		"id": "joker.golden_capture",
		"cost": 5,
		"name_key": "JOKER_GOLDEN_CAP_NAME",
		"desc_key": "JOKER_GOLDEN_CAP_DESC",
	},
	{
		"id": "joker.go_master",
		"cost": 6,
		"name_key": "JOKER_GO_MASTER_NAME",
		"desc_key": "JOKER_GO_MASTER_DESC",
	},
	{
		"id": "joker.void_walker",
		"cost": 6,
		"name_key": "JOKER_VOID_WALKER_NAME",
		"desc_key": "JOKER_VOID_WALKER_DESC",
	},
	{
		"id": "joker.bluff_bounty",
		"cost": 5,
		"name_key": "JOKER_BLUFF_BOUNTY_NAME",
		"desc_key": "JOKER_BLUFF_BOUNTY_DESC",
	},
	{
		"id": "joker.lucky_six",
		"cost": 5,
		"name_key": "JOKER_LUCKY_SIX_NAME",
		"desc_key": "JOKER_LUCKY_SIX_DESC",
	},
]

const TAROT_CATALOG: Array[Dictionary] = [
	{
		"id": "tarot.fool",
		"cost": 3,
		"needs_target": false,
		"name_key": "TAROT_FOOL_NAME",
		"desc_key": "TAROT_FOOL_DESC",
	},
	{
		"id": "tarot.magician",
		"cost": 4,
		"needs_target": true,
		"name_key": "TAROT_MAGICIAN_NAME",
		"desc_key": "TAROT_MAGICIAN_DESC",
	},
	{
		"id": "tarot.death",
		"cost": 4,
		"needs_target": true,
		"name_key": "TAROT_DEATH_NAME",
		"desc_key": "TAROT_DEATH_DESC",
	},
	{
		"id": "tarot.hanged_man",
		"cost": 4,
		"needs_target": true,
		"name_key": "TAROT_HANGED_NAME",
		"desc_key": "TAROT_HANGED_DESC",
	},
	{
		"id": "tarot.star",
		"cost": 5,
		"needs_target": true,
		"name_key": "TAROT_STAR_NAME",
		"desc_key": "TAROT_STAR_DESC",
	},
	{
		"id": "tarot.tower",
		"cost": 4,
		"needs_target": false,
		"name_key": "TAROT_TOWER_NAME",
		"desc_key": "TAROT_TOWER_DESC",
	},
]

const SHOP_PIECE_POOL: Array[Dictionary] = [
	{"unit_type": ChessConstants.PAWN, "cost": 2},
	{"unit_type": ChaosAmalgamRules.UNIT_CANNON, "cost": 4},
	{"unit_type": ChessConstants.KNIGHT, "cost": 4},
	{"unit_type": ChessConstants.ROOK, "cost": 5},
]

var gold: int = 8
var match_index: int = 1
var augments: Array[String] = []
var jokers: Array[String] = []
var tarot_hand: Array[String] = ["tarot.fool", "tarot.death"]
var starting_bench: Array[String] = []
var king_upgraded: bool = false
var used_tarot_echo_this_match: bool = false


func reset_run() -> void:
	gold = 8
	match_index = 1
	augments.clear()
	jokers.clear()
	tarot_hand = ["tarot.fool", "tarot.death"]
	starting_bench.clear()
	king_upgraded = false
	used_tarot_echo_this_match = false


func roll_augment_choices(rng: SeededRNG, count: int = 3) -> Array[Dictionary]:
	var pool: Array[Dictionary] = []
	for a: Dictionary in AUGMENT_CATALOG:
		if not augments.has(str(a["id"])):
			pool.append(a)
	var out: Array[Dictionary] = []
	while out.size() < count and not pool.is_empty():
		var idx: int = rng.randi_range_domain(SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, pool.size() - 1)
		out.append(pool[idx])
		pool.remove_at(idx)
	return out


func roll_shop_offers(rng: SeededRNG) -> Array[Dictionary]:
	var offers: Array[Dictionary] = []
	# 1-2 Jokers (if available), 1-2 Tarots, 1-2 Pieces
	var avail_jokers: Array[Dictionary] = []
	for j: Dictionary in JOKER_CATALOG:
		if not jokers.has(str(j["id"])):
			avail_jokers.append(j)
	if not avail_jokers.is_empty():
		var ji: int = rng.randi_range_domain(
			SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, avail_jokers.size() - 1
		)
		var j_item: Dictionary = avail_jokers[ji].duplicate(true)
		j_item["kind"] = "joker"
		offers.append(j_item)

	for _k: int in range(2):
		var ti: int = rng.randi_range_domain(
			SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, TAROT_CATALOG.size() - 1
		)
		var t_item: Dictionary = TAROT_CATALOG[ti].duplicate(true)
		t_item["kind"] = "tarot"
		offers.append(t_item)

	var pi: int = rng.randi_range_domain(
		SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, SHOP_PIECE_POOL.size() - 1
	)
	var p_item: Dictionary = SHOP_PIECE_POOL[pi].duplicate(true)
	p_item["kind"] = "piece"
	offers.append(p_item)
	return offers


func buy_offer(offer: Dictionary) -> bool:
	var cost: int = int(offer.get("cost", 99))
	if gold < cost:
		return false
	var kind: String = str(offer.get("kind", ""))
	if kind == "joker":
		if jokers.size() >= 5 or jokers.has(str(offer["id"])):
			return false
		gold -= cost
		jokers.append(str(offer["id"]))
		return true
	elif kind == "tarot":
		if tarot_hand.size() >= 4:
			return false
		gold -= cost
		tarot_hand.append(str(offer["id"]))
		return true
	elif kind == "piece":
		if starting_bench.size() >= 8:
			return false
		gold -= cost
		starting_bench.append(str(offer["unit_type"]))
		return true
	return false


func add_random_tarot(rng: SeededRNG) -> String:
	if tarot_hand.size() >= 4:
		return ""
	var ti: int = rng.randi_range_domain(
		SeededRNG.DOMAIN_BOSS_BEHAVIOR, 0, TAROT_CATALOG.size() - 1
	)
	var tid: String = str(TAROT_CATALOG[ti]["id"])
	tarot_hand.append(tid)
	return tid


static func get_tarot_def(tarot_id: String) -> Dictionary:
	for t: Dictionary in TAROT_CATALOG:
		if str(t["id"]) == tarot_id:
			return t
	return {}


static func get_joker_def(joker_id: String) -> Dictionary:
	for j: Dictionary in JOKER_CATALOG:
		if str(j["id"]) == joker_id:
			return j
	return {}


static func get_augment_def(aug_id: String) -> Dictionary:
	for a: Dictionary in AUGMENT_CATALOG:
		if str(a["id"]) == aug_id:
			return a
	return {}


func apply_tarot_in_match(
	state: MatchState,
	tarot_idx: int,
	target_pos: Vector2i = Vector2i(-1, -1),
	second_pos: Vector2i = Vector2i(-1, -1),
) -> Dictionary:
	if tarot_idx < 0 or tarot_idx >= tarot_hand.size():
		return {"ok": false}
	var tid: String = tarot_hand[tarot_idx]
	var used: bool = false
	var msg_key: String = ""

	if tid == "tarot.fool":
		state.resources[ChaosAmalgamRules.RES_DICE_VAL] = 6
		state.resources[ChaosAmalgamRules.RES_EXTRA_MOVES] = (
			int(state.resources.get(ChaosAmalgamRules.RES_EXTRA_MOVES, 0)) + 1
		)
		used = true
		msg_key = "TAROT_USED_FOOL"
	elif tid == "tarot.tower":
		state.resources[ChallengeManager.RESOURCE_BLUFF_LOCK] = 2
		ChaosAmalgamRules.add_to_bench(state, ChessConstants.WHITE, ChessConstants.KNIGHT)
		used = true
		msg_key = "TAROT_USED_TOWER"
	elif tid == "tarot.magician":
		var u: Unit = state.get_unit_at(target_pos)
		var is_wp: bool = u != null and u.controller_id == ChessConstants.WHITE
		if is_wp and u.unit_type == ChessConstants.PAWN:
			u.unit_type = ChaosAmalgamRules.UNIT_CANNON
			used = true
			msg_key = "TAROT_USED_MAGICIAN"
	elif tid == "tarot.death":
		if state.board.is_in_bounds(target_pos):
			var occ: Unit = state.get_unit_at(target_pos)
			if occ == null or occ.unit_type != ChessConstants.KING:
				if occ != null:
					if occ.controller_id != ChessConstants.WHITE:
						ChaosAmalgamRules.add_to_bench(state, ChessConstants.WHITE, occ.unit_type)
					state.units.erase(occ.id)
				state.board.set_tile(target_pos, ChaosEnums.TileState.VOID, 0)
				used = true
				msg_key = "TAROT_USED_DEATH"
	elif tid == "tarot.star":
		var u: Unit = state.get_unit_at(target_pos)
		if u != null and u.controller_id == ChessConstants.WHITE and u.get_star_level() < 2:
			u.set_star_level(2)
			if u.unit_type == ChessConstants.KING:
				king_upgraded = true
			used = true
			msg_key = "TAROT_USED_STAR"
	elif tid == "tarot.hanged_man":
		var u1: Unit = state.get_unit_at(target_pos)
		var u2: Unit = state.get_unit_at(second_pos)
		if u1 != null and u2 != null and u1.id != u2.id:
			var tmp: Vector2i = u1.pos
			u1.pos = u2.pos
			u2.pos = tmp
			used = true
			msg_key = "TAROT_USED_HANGED"

	if not used:
		return {"ok": false}

	tarot_hand.remove_at(tarot_idx)
	var echoed: bool = false
	if augments.has("aug.tarot_echo") and not used_tarot_echo_this_match:
		used_tarot_echo_this_match = true
		if tarot_hand.size() < 4:
			tarot_hand.append(tid)
			echoed = true
	return {"ok": true, "tarot_id": tid, "msg_key": msg_key, "echoed": echoed}
