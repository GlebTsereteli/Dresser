// feather ignore all

/// @ignore
function __DresserSystem() {
	static _system = {
		format: undefined,
		formatDir: undefined,
		dirNames4: undefined,
		dirNames8: undefined,
		cache: {},
	};
	
	return _system;
}

/// @ignore
function __DresserValidateFormat(_result, _caller) {
	if (not is_string(_result)) {
		__DresserErrorExpected(_caller, "the callback to return a string", _result);
	}
}

/// @ignore
function __DresserValidateDirNames(_names, _count, _caller) {
	static _IsString = function(_name) {
		return is_string(_name);
	};
	
	var _valid = (is_array(_names) and (array_length(_names) == _count) and array_all(_names, _IsString) and (array_length(array_unique(_names)) == _count));
	if (not _valid) {
		__DresserErrorExpected(_caller, $"an array of {_count} unique string direction names", _names);
	}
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

/// @ignore
function __DresserErrorExpected(_caller, _expected, _got) {
	__DresserError($"{_caller}: Expected {_expected}, got <{_got}>.");
}
