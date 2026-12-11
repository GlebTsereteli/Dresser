// feather ignore all

/// @ignore
function __SpriterySystem() {
	static _system = {
		format: undefined,
	};
	
	return _system;
}

/// @ignore
function __SpriteryLog(_message) {
	show_debug_message($"[{__SPRITERY_NAME}] {_message}.");
}

/// @ignore
function __SpriteryError(_message) {
	var _div = $"\n{string_repeat("—", 100)}\n";
	show_error($"\n{_div}[{__SPRITERY_NAME} {__SPRITERY_VERSION}] ERROR!\n \n{_message}{_div}\n", true);
}
