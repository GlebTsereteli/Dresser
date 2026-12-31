// feather ignore all

/// @ignore
function __Dresser(_entity, _states) constructor {
	#region __private
	
	/*@ignore*/ __entity = _entity;
	/*@ignore*/ __states = array_unique(_states);
	/*@ignore*/ __sprites = {};
	/*@ignore*/ __built = false;
	/*@ignore*/ __fallback = undefined;
	
	/// @ignore
	static __Parse = undefined;
	
	/// @ignore
	static __GetMessagePrefix = function() {
		return $"{__DresserCleanName(instanceof(self))}(\"{__entity}\")";
	};
	
	/// @ignore
	static __Error = function(_message) {
		__DresserError($"{__GetMessagePrefix()}: {_message}");
	};
	
	/// @ignore
	static __ErrorState = function(_state) {
		var _states = string_join_ext(", ", struct_get_names(__sprites));
		__Error($"Unknown state <{_state}>. Expected one of: {_states}.");
	};
	
	/// @ignore
	static __ReportMissing = function(_missing, _fallback) {
		static _width = 100;
		static _title = $"[{__DRESSER_NAME}] WARNING!";
		static _footer = string_repeat("—", _width);
		static _header = string_copy($"——— {_title} {_footer}", 1, _width);
		
		_missing = array_unique(_missing);
		var _n = array_length(_missing);
		if (_n == 0) return;
		
		var _scope = (__fallback == undefined) ? "global" : "local";
		var _message = $"{__GetMessagePrefix()}: Missing sprite{(_n > 1) ? "s" : ""} (using {_scope} fallback <{sprite_get_name(_fallback)}> instead)\n- ";
		_message += string_join_ext("\n- ", _missing);
		
		if (DRESSER_MISSING_LOG) {
			show_debug_message($"\n{_header}\n{_message}\n{_footer}\n");
		}
		if (DRESSER_MISSING_POPUP) {
			show_message($"{_title}\n\n{_message}");
		}
	};
	
	#endregion
}
