class_name SeededRNG
extends RefCounted

const DOMAIN_COMBAT: String = "combat"
const DOMAIN_BOSS_BEHAVIOR: String = "boss_behavior"
const DOMAIN_BOSS_PRESENTATION: String = "boss_presentation"

var _base_seed: int = 0
var _domains: Dictionary = {}


func _init(base_seed: int = 1) -> void:
	_base_seed = base_seed
	for domain: String in [DOMAIN_COMBAT, DOMAIN_BOSS_BEHAVIOR, DOMAIN_BOSS_PRESENTATION]:
		_ensure_domain(domain)


func _ensure_domain(domain: String) -> RandomNumberGenerator:
	if not _domains.has(domain):
		var rng := RandomNumberGenerator.new()
		rng.seed = _derive_domain_seed(_base_seed, domain)
		_domains[domain] = rng
	return _domains[domain] as RandomNumberGenerator


func _derive_domain_seed(base_seed: int, domain: String) -> int:
	var h: int = 1469598103934665603
	for i: int in range(domain.length()):
		h = (h ^ domain.unicode_at(i)) * 1099511628211
	return abs(base_seed ^ h)


func randi_range_domain(domain: String, min_val: int, max_val: int) -> int:
	return _ensure_domain(domain).randi_range(min_val, max_val)


func randf_domain(domain: String) -> float:
	return _ensure_domain(domain).randf()


func to_dict() -> Dictionary:
	var out: Dictionary = {"base_seed": _base_seed, "domains": {}}
	var domain_map: Dictionary = out["domains"]
	for domain_key: String in _domains.keys():
		var rng: RandomNumberGenerator = _domains[domain_key] as RandomNumberGenerator
		domain_map[domain_key] = {"seed": rng.seed, "state": rng.state}
	return out


static func from_dict(data: Dictionary) -> SeededRNG:
	var base_seed: int = int(data.get("base_seed", 1))
	var instance := SeededRNG.new(base_seed)
	var domain_map: Dictionary = data.get("domains", {})
	for domain_key: String in domain_map.keys():
		var entry: Dictionary = domain_map[domain_key]
		var rng := RandomNumberGenerator.new()
		rng.seed = int(entry.get("seed", 1))
		rng.state = int(entry.get("state", 0))
		instance._domains[domain_key] = rng
	return instance
