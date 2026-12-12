// feather ignore all

/// @ignore
function __DresserDir(_entity, _states, _dirs) : Dresser(_entity, _states) constructor {
	static Get = function(_state, _dir) {
		__DRESSER_CATCH_UNBUILT;
		
		var _sprites = __sprites[$ _state];
		return (is_undefined(_sprites) ? undefined : _sprites[_dir]);
	};
	
	#region __private
	
	/*@ignore*/ __dirs = _dirs;
	
	/// @ignore
	static __GetFormat = function() {
		var _format = __system.formatDir;
		if (_format == undefined) {
			__Error("No directional sprite name format set. Call DresserFormatDir() before building.");
		}
		
		return _format;
	};
	
	/// @ignore
	static __ParseSprites = function() {
		var _format = __GetFormat();
		var _names = ((__dirs == 4) ? __system.dirNames4 : __system.dirNames8);
		if (_names == undefined) {
			__Error($"No {__dirs}dir direction names set. Call DresserDirs{__dirs}() before building.");
		}
		var _errors = [];
		
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i];
			var _sprites = array_create(__dirs, undefined);
			var _j = 0; repeat (__dirs) {
				var _dirName = _names[_j];
				_sprites[_j] = __FindSprite($"{_state} {_dirName}", _format(__entity, _state, _dirName), _errors);
				_j++;
			}
			
			__sprites[$ _state] = _sprites;
			_i++;
		}
		
		__ReportErrors(_errors);
	};
	
	#endregion
}
