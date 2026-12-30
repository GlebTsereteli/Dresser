// feather ignore all

/// @ignore
function __DresserSystem() {
	static _system = {
		__format: undefined,
		__formatDir: undefined,
		__dirNames4: undefined,
		__dirNames8: undefined,
		__fallback: __DRESSER_FALLBACK,
		__cache: {},
	};
	
	return _system;
}

#region Validation

/// @ignore
function __DresserValidateFormat(_result, _caller) {
	if (not is_string(_result)) {
		__DresserErrorExpected(_caller, "the callback to return a string", _result);
	}
}

/// @ignore
function __DresserValidateDirNames(_names, _count, _caller) {
	var _valid = (is_array(_names) and (array_length(_names) == _count) and array_all(_names, is_string) and (array_length(array_unique(_names)) == _count));
	if (not _valid) {
		__DresserErrorExpected(_caller, $"an array of {_count} unique string direction names", _names);
	}
}

/// @ignore
function __DresserValidateSprite(_sprite, _caller) {
	if (not (is_handle(_sprite) and sprite_exists(_sprite))) {
		__DresserErrorExpected(_caller, "an existing sprite", _sprite);
	}
}

#endregion
#region Logging

/// @ignore
function __DresserCleanName(_name) {
	return string_delete(_name, 1, string_last_pos("Dresser", _name) - 1);
}

/// @ignore
function __DresserLog(_message) {
	show_debug_message($"[{__DRESSER_NAME}] {_message}.");
}

/// @ignore
function __DresserError(_message) {
	static _div = $"\n{string_repeat("—", 100)}\n";
	show_error($"\n{_div}[{__DRESSER_NAME} {__DRESSER_VERSION}] ERROR!\n \n{_message}{_div}\n", true);
}

/// @ignore
function __DresserErrorExpected(_caller, _expected, _got) {
	__DresserError($"{_caller}: Expected {_expected}, got <{_got}>.");
}

#endregion
