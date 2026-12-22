// feather ignore all

/// Sets the callback used to build sprite names for `Dresser()`. Call once at game start, before building sprites.
/// The callback is called once per state and must return the sprite name, where `entity` is the name passed to `Dresser()` and `state` is one of its states.
/// - - -
/// Example for `sprPlatPlayerRun`: `function(_entity, _state) { return $"spr{_entity}{_state}"; };`
/// Example for `spr_player_run`: `function(_entity, _state) { return $"spr_{_entity}_{_state}"; };`
/// 
/// @param {Function} callback The function to build sprite names with. Format: `function(entity, state)`, must return a `String`.
/// 
/// @returns {Undefined}
/// @url TODO
function DresserSetupFormat(_callback) {
	__DRESSER_SETUP_FORMAT;
	__DresserValidateFormat(_callback("Entity", "State"), _funcName);
	__DresserSystem().format = _callback;
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Format set");
	}
}

/// Sets the callback used to build sprite names for `Dresser4Dir()` and `Dresser8Dir()`. Call once at game start, before building sprites.
/// The callback is called once per state and direction and must return the sprite name.
/// `entity` is the name passed to `Dresser4Dir()` or `Dresser8Dir()`, `state` is one of its states and `dir` is a direction name set with `DresserSetup4DirNames()` or `DresserSetup8DirNames()`.
/// - - -
/// Example for `spr8DPlayerRunNE`: `function(_entity, _state, _dir) { return $"spr{_entity}{_state}{_dir}"; };`
/// Example for `spr_player_run_ne`: `function(_entity, _state, _dir) { return $"spr_{_entity}_{_state}_{_dir}"; };`
/// 
/// @param {Function} callback The function to build sprite names with. Format: `function(entity, state, dir)`, must return a `String`.
/// 
/// @returns {Undefined}
/// @url TODO
function DresserSetupFormatDir(_callback) {
	__DRESSER_SETUP_FORMAT;
	__DresserValidateFormat(_callback("Entity", "State", "Dir"), _funcName);
	__DresserSystem().formatDir = _callback;
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Directional format set");
	}
}

/// Sets the direction names used for `Dresser4Dir()`. Call once at game start, before building sprites.
/// Names are passed to the `DresserSetupFormatDir()` callback and must be unique.
/// - - -
/// Common options, in index order:
/// - Compass short: `E`, `N`, `W`, `S`
/// - Compass long: `East`, `North`, `West`, `South`
/// - Directional: `Right`, `Up`, `Left`, `Down`
/// 
/// @param {Array<String>} names The `4` direction names, in `DRESSER_4DIR_*` index order.
/// 
/// @returns {Undefined}
/// @url TODO
function DresserSetup4DirNames(_names) {
	__DRESSER_SETUP;
	__DresserValidateDirNames(_names, 4, _funcName);
	__DresserSystem().dirNames4 = variable_clone(_names);
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Names set to {_names}");
	}
}

/// Sets the direction names used for `Dresser8Dir()`. Call once at game start, before building sprites.
/// Names are passed to the `DresserSetupFormatDir()` callback and must be unique.
/// - - -
/// Common options, in index order:
/// - Compass short: `E`, `NE`, `N`, `NW`, `W`, `SW`, `S`, `SE`
/// - Compass long: `East`, `NorthEast`, `North`, `NorthWest`, `West`, `SouthWest`, `South`, `SouthEast`
/// - Directional: `Right`, `UpRight`, `Up`, `UpLeft`, `Left`, `DownLeft`, `Down`, `DownRight`
/// 
/// @param {Array<String>} names The `8` direction names, in `DRESSER_8DIR_*` index order.
/// 
/// @returns {Undefined}
/// @url TODO
function DresserSetup8DirNames(_names) {
	__DRESSER_SETUP;
	__DresserValidateDirNames(_names, 8, _funcName);
	__DresserSystem().dirNames8 = variable_clone(_names);
	
	if (DRESSER_LOG_ENABLED) {
		__DresserLog($"{_funcName}: Names set to {_names}");
	}
}
