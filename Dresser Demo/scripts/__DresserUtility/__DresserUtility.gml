// feather ignore all

/// @ignore
function __DresserSystem() {
	static _system = {
		format: undefined,
	};
	
	return _system;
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
