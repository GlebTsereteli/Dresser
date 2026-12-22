// feather ignore all

#region Info

#macro __DRESSER_VERSION "v1.0.0" // major.minor.patch
#macro __DRESSER_DATE "2026.12.20" // year.month.day
#macro __DRESSER_NAME "Dresser"

#endregion
#region Setup

#macro __DRESSER_SETUP \
static _funcName = string_replace(_GMFUNCTION_, "gml_Script_", "") + "()";

#macro __DRESSER_SETUP_FORMAT \
__DRESSER_SETUP; \
if (not is_callable(_callback)) { \
	__DresserErrorExpected(_funcName, "a function", _callback); \
}

#endregion
#region Shared

// Fallback
#macro __DRESSER_FALLBACK asset_get_index("__DresserFallbackSprite")
#macro __DRESSER_GET_FALLBACK (__fallback ?? __DresserSystem().__fallback)

#macro __DRESSER_SET_FALLBACK \
if (__built) { \
	if (DRESSER_LOG_ENABLED) { \
		__DresserLog($"{__GetMessagePrefix()}: Fallback ignored, already built. Call .Fallback() before .Build()"); \
	} \
	return self; \
} \
__DresserValidateSprite(_sprite, $"{__GetMessagePrefix()}.Fallback()"); \
__fallback = _sprite; \
return self;

// Catch
#macro __DRESSER_CATCH_BUILT \
if (__built) { \
	if (DRESSER_LOG_ENABLED) { \
		__DresserLog($"{__GetMessagePrefix()}: Already built"); \
	} \
	return self; \
}

#macro __DRESSER_CATCH_UNBUILT \
if (not __built) { \
	__Error("Called before .Build()."); \
}

// Others
#macro __DRESSER_FIND_SPRITE \
var _sprite = asset_get_index(_name); \
if (not sprite_exists(_sprite)) { \
	array_push(_missing, _name); \
	_sprite = _fallback; \
}

#macro __DRESSER_BUILD \
__DRESSER_CATCH_BUILT; \
var _cache = __DresserSystem().__cache; \
var _key = $"{instanceof(self)}:{__entity}"; \
var _cached = _cache[$ _key]; \
if (_cached != undefined) { \
	__sprites = _cached; \
	__built = true; \
	return self; \
} \
__Parse(); \
__built = true; \
_cache[$ _key] = __sprites; \
if (DRESSER_LOG_ENABLED) { \
	__DresserLog($"{__GetMessagePrefix()}: Built {struct_names_count(__sprites)} states: {__states}"); \
} \
return self;

#macro __DRESSER_GET_ALL \
__DRESSER_CATCH_UNBUILT; \
return variable_clone(__sprites);

#endregion
#region Directional

#macro __DRESSER_DIR_GET \
__DRESSER_CATCH_UNBUILT; \
var _sprites = __sprites[$ _state]; \
if (_sprites == undefined) { \
	__ErrorState(_state); \
} \
return _sprites[_dir];

#macro __DRESSER_DIR_GET_FROM_ANGLE \
var _dir = round(_angle * __dirs / 360) mod __dirs; \
if (_dir < 0) { \
	_dir += __dirs; \
} \
return Get(_state, _dir);

#endregion
