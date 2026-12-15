// feather ignore all

function Dresser(_entity, _states) : __Dresser("Dresser", _entity, _states) constructor {
	static Get = function(_state) {
		__DRESSER_CATCH_UNBUILT;
		
		return __sprites[$ _state];
	};
	
	#region __private
	
	/// @ignore
	static __Parse = function() {
		var _format = __DresserSystem().format;
		if (_format == undefined) {
			__Error("No sprite name format set. Call DresserSetupFormat() before building.");
		}
		
		var _errors = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i++];
			var _label = _state;
			var _name = _format(__entity, _state);
			__DRESSER_FIND_SPRITE;
			if (_sprite != undefined) {
				__sprites[$ _state] = _sprite;
			}
		}
		
		__DRESSER_REPORT_ERRORS;
	};
	
	#endregion
}
