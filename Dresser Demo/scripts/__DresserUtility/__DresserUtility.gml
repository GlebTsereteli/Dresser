// feather ignore all

/// @ignore
function __DresserSystem() {
	static _system = {
		format: undefined,
		formatDir: undefined,
		dirNames4: undefined,
		dirNames8: undefined,
	};
	
	return _system;
}

/// @ignore
function __DresserValidateDirNames(_names, _count, _caller) {
	var _valid = is_array(_names) and (array_length(_names) == _count) and (array_length(array_unique(_names)) == _count);
	if (_valid) {
		var _i = 0; repeat (_count) {
			if (not is_string(_names[_i++])) {
				_valid = false;
				break;
			}
		}
	}
	if (not _valid) {
		__DresserError($"{_caller}: Expected an array of {_count} unique direction name strings, got {_names}.");
	}
	
	return variable_clone(_names);
}

/// @ignore
function __DresserLog(_message) {
	show_debug_message($"[{__DRESSER_NAME}] {_message}.");
}

/// @ignore
function __DresserError(_message) {
	var _div = $"\n{string_repeat("—", 100)}\n";
	show_error($"\n{_div}[{__DRESSER_NAME} {__DRESSER_VERSION}] ERROR!\n \n{_message}{_div}\n", true);
}
