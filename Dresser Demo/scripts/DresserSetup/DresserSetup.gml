// feather ignore all

#region General

/// Sets the callback used to build sprite names for `Dresser()`. Call once at game start, before building sprites.
/// The callback is called once per state and must return the sprite name, where `entity` is the name passed to `Dresser()` and `state` is one of its states.
/// - - -
/// Example for `sprPlatPlayerRun`: `function(_entity, _state) { return $"spr{_entity}{_state}"; };`
/// Example for `spr_player_run`: `function(_entity, _state) { return $"spr_{_entity}_{_state}"; };`
/// 
/// @param {Function} callback The function to build sprite names with. Format: `function(entity, state)`, must return a `String`.
/// 
/// @returns {Undefined}
/// @url https://glebtsereteli.github.io/Dresser/api/setup#dressersetformat
function DresserSetFormat(_callback) {
	__DRESSER_SETUP_FORMAT;
	
	var _result = _callback("<ENTITY>", "<STATE>");
	__DresserValidateFormat(_result, _funcName);
	__DresserSystem().__format = _callback;
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Format set to \"{_result}\"");
	}
}

/// Sets the global fallback sprite, used in place of missing sprites. Call once at game start, before building sprites.
/// Can be overridden individually per Dresser via `.Fallback()`. If never set, Dresser uses its own built-in fallback sprite (__DresserFallbackSprite).
/// 
/// @param {Asset.GMSprite} sprite The sprite to use in place of missing sprites.
/// 
/// @returns {Undefined}
/// @url https://glebtsereteli.github.io/Dresser/api/setup#dressersetfallback
function DresserSetFallback(_sprite) {
	__DRESSER_SETUP;
	__DresserValidateSprite(_sprite, _funcName);
	__DresserSystem().__fallback = _sprite;
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Fallback set to <{sprite_get_name(_sprite)}>");
	}
}

#endregion
#region Directional

/// Sets the callback used to build sprite names for `Dresser4Dir()` and `Dresser8Dir()`. Call once at game start, before building sprites.
/// The callback is called once for each state + direction pair and must return the sprite name.
/// `entity` is the name passed to `Dresser4Dir()` or `Dresser8Dir()`, `state` is one of its states and `dir` is a direction name set with `DresserSet4DirNames()` or `DresserSet8DirNames()`.
/// - - -
/// Example for `sprPlayerRunNE`: `function(_entity, _state, _dir) { return $"spr{_entity}{_state}{_dir}"; };`
/// Example for `spr_player_run_ne`: `function(_entity, _state, _dir) { return $"spr_{_entity}_{_state}_{_dir}"; };`
/// 
/// @param {Function} callback The function to build sprite names with. Format: `function(entity, state, dir)`, must return a `String`.
/// 
/// @returns {Undefined}
/// @url https://glebtsereteli.github.io/Dresser/api/setup#dressersetformatdir
function DresserSetFormatDir(_callback) {
	__DRESSER_SETUP_FORMAT;
	
	var _result = _callback("<ENTITY>", "<STATE>", "<DIR>");
	__DresserValidateFormat(_result, _funcName);
	__DresserSystem().__formatDir = _callback;
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Directional format set to \"{_result}\"");
	}
}

/// Sets the direction names used for `Dresser4Dir()`. Call once at game start, before building sprites.
/// Names are passed to the `DresserSetFormatDir()` callback. For mirroring, repeat a name to reuse its sprites for the opposite direction, then mirror them when drawing.
/// - - -
/// Common options, in index order:
/// - Compass short: `E`, `N`, `W`, `S`
/// - Compass short, mirrored: `E`, `N`, `E`, `S` (`E` reused)
/// - Compass long: `East`, `North`, `West`, `South`
/// - Directional: `Right`, `Up`, `Left`, `Down`
/// 
/// @param {Array<String>} names The `4` direction names, in `DRESSER_4DIR_*` index order.
/// 
/// @returns {Undefined}
/// @url https://glebtsereteli.github.io/Dresser/api/setup#dresserset4dirnames
function DresserSet4DirNames(_names) {
	__DRESSER_SETUP;
	__DresserValidateDirNames(_names, 4, _funcName);
	__DresserSystem().__dirNames4 = variable_clone(_names);
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Names set to {_names}");
	}
}

/// Sets the direction names used for `Dresser8Dir()`. Call once at game start, before building sprites.
/// Names are passed to the `DresserSetFormatDir()` callback. For mirroring, repeat a name to reuse its sprites for the opposite direction, then mirror them when drawing.
/// - - -
/// Common options, in index order:
/// - Compass short: `E`, `NE`, `N`, `NW`, `W`, `SW`, `S`, `SE`
/// - Compass short, mirrored: `E`, `NE`, `N`, `NE`, `E`, `SE`, `S`, `SE` (`NE`, `E` and `SE` reused)
/// - Compass long: `East`, `NorthEast`, `North`, `NorthWest`, `West`, `SouthWest`, `South`, `SouthEast`
/// - Directional: `Right`, `UpRight`, `Up`, `UpLeft`, `Left`, `DownLeft`, `Down`, `DownRight`
/// 
/// @param {Array<String>} names The `8` direction names, in `DRESSER_8DIR_*` index order.
/// 
/// @returns {Undefined}
/// @url https://glebtsereteli.github.io/Dresser/api/setup#dresserset8dirnames
function DresserSet8DirNames(_names) {
	__DRESSER_SETUP;
	__DresserValidateDirNames(_names, 8, _funcName);
	__DresserSystem().__dirNames8 = variable_clone(_names);
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Names set to {_names}");
	}
}

#endregion
