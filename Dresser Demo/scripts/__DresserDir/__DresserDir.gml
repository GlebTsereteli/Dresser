// feather ignore all

/// @ignore
function __DresserDir(_entity, _states, _dirs) : __Dresser(_entity, _states) constructor {
	#region __private
	
	/*@ignore*/ __dirs = _dirs;
	
	/// @ignore
	static __Parse = function() {
		var _format = __DresserSystem().__formatDir;
		if (_format == undefined) {
			__Error("No directional sprite name format set. Call DresserSetupFormatDir() before building.");
		}
		var _names = ((__dirs == 4) ? __DresserSystem().__dirNames4 : __DresserSystem().__dirNames8);
		if (_names == undefined) {
			__Error($"No {__dirs}dir direction names set. Call DresserSetup{__dirs}DirNames() before building.");
		}
		
		var _fallback = __DRESSER_GET_FALLBACK;
		var _missing = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i++];
			var _sprites = array_create(__dirs, undefined);
			
			var _j = 0; repeat (__dirs) {
				var _name = _format(__entity, _state, _names[_j]);
				__DRESSER_FIND_SPRITE;
				_sprites[_j++] = _sprite;
			}
			
			__sprites[$ _state] = _sprites;
		}
		
		__ReportMissing(_missing, _fallback);
	};
	
	#endregion
}
