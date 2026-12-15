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
function __DresserValidateFormat(_callback, _caller) {
	if (not is_callable(_callback)) {
		__DresserError($"{_caller}: Expected a function, got {_callback}.");
	}
	
	return _callback;
}

/// @ignore
function __DresserValidateDirNames(_names, _count, _caller) {
	var _valid = (is_array(_names) and (array_length(_names) == _count) and (array_length(array_unique(_names)) == _count));
	if (not _valid) {
		__DresserError($"{_caller}: Expected an array of {_count} unique direction names, got {_names}.");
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
