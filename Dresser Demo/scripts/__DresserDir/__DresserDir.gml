// feather ignore all

/// @ignore
function __DresserDir(_class, _entity, _states, _dirs) : __Dresser(_class, _entity, _states) constructor {
	static Get = function(_state, _dir) {
		__DRESSER_CATCH_UNBUILT;
		
		var _sprites = __sprites[$ _state];
		return (is_undefined(_sprites) ? undefined : _sprites[_dir]);
	};
	
	static GetFromAngle = function(_state, _angle) {
		var _dir = round(_angle * __dirs / 360) mod __dirs;
		if (_dir < 0) {
			_dir += __dirs;
		}
		
		return Get(_state, _dir);
	};
	
	#region __private
	
	/*@ignore*/ __dirs = _dirs;
	
	/// @ignore
	static __Parse = function() {
		var _format = __DresserSystem().formatDir;
		if (_format == undefined) {
			__Error("No directional sprite name format set. Call DresserSetupFormatDir() before building.");
		}
		var _names = ((__dirs == 4) ? __DresserSystem().dirNames4 : __DresserSystem().dirNames8);
		if (_names == undefined) {
			__Error($"No {__dirs}dir direction names set. Call DresserSetup{__dirs}DirNames() before building.");
		}
		
		var _errors = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i++];
			var _sprites = array_create(__dirs, undefined);
			
			var _j = 0; repeat (__dirs) {
				var _label = $"{_state} {_names[_j]}";
				var _name = _format(__entity, _state, _names[_j]);
				__DRESSER_FIND_SPRITE;
				_sprites[_j++] = _sprite;
			}
			
			__sprites[$ _state] = _sprites;
		}
		
		__DRESSER_REPORT_ERRORS;
	};
	
	#endregion
}
