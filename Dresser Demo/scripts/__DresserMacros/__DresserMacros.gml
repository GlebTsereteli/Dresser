// feather ignore all

#region Info

#macro __DRESSER_VERSION "v1.0.0" // major.minor.patch
#macro __DRESSER_DATE "202X.XX.XX" // year.month.day
#macro __DRESSER_NAME "Dresser"

#endregion
#region Internal

#macro __DRESSER_CATCH_BUILT \
if (__built) { \
	if (DRESSER_LOG_ENABLED) { \
		__DresserLog($"{__messagePrefix}: Already built"); \
	} \
	return self; \
}

#macro __DRESSER_CATCH_UNBUILT \
if (not __built) { \
	__Error("Called before .Build()."); \
}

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
