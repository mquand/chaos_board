class_name StateHash
extends RefCounted


static func canonical_json(value: Variant) -> String:
	return JSON.stringify(_sort_recursive(value))


static func sha256_of_dict(data: Dictionary) -> String:
	var text: String = canonical_json(data)
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(text.to_utf8_buffer())
	return ctx.finish().hex_encode()


static func _sort_recursive(value: Variant) -> Variant:
	if value is Dictionary:
		var src: Dictionary = value
		var keys: Array = src.keys()
		keys.sort_custom(func(a: Variant, b: Variant) -> bool: return str(a) < str(b))
		var sorted_dict: Dictionary = {}
		for k: Variant in keys:
			sorted_dict[str(k)] = _sort_recursive(src[k])
		return sorted_dict
	if value is Array:
		var src_arr: Array = value
		var out_arr: Array = []
		for item: Variant in src_arr:
			out_arr.append(_sort_recursive(item))
		return out_arr
	if value is Vector2i:
		var v: Vector2i = value
		return [v.x, v.y]
	return value
