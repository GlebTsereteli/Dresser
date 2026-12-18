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
	__DresserError($"{_funcName}: Expected a function, got {_callback}."); \
}

#endregion
#region Catch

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

#endregion
#region Shared

#macro __DRESSER_BUILD \
__DRESSER_CATCH_BUILT; \
var _cache = __DresserSystem().cache; \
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
return ((_sprites == undefined) ? undefined : _sprites[_dir]);

#macro __DRESSER_DIR_GET_FROM_ANGLE \
var _dir = round(_angle * __dirs / 360) mod __dirs; \
if (_dir < 0) { \
	_dir += __dirs; \
} \
return Get(_state, _dir);

#endregion
#region Misc

#macro __DRESSER_FIND_SPRITE \
var _sprite = undefined; \
var _type = asset_get_type(_name); \
if (_type == asset_unknown) { \
	array_push(_errors, $"{_label}: \"{_name}\" not found."); \
} \
else if (_type != asset_sprite) { \
	array_push(_errors, $"{_label}: \"{_name}\" is not a sprite."); \
} \
else { \
	_sprite = asset_get_index(_name); \
}

#macro __DRESSER_REPORT_ERRORS \
var _errorsN = array_length(_errors); \
if (_errorsN > 0) { \
	__Error($"{_errorsN} sprite issue{(_errorsN > 1) ? "s" : ""}:\n- " + string_join_ext("\n- ", _errors)); \
}

#endregion
