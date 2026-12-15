
function DemoInit() {
	randomize();
	
	// @DRESSER: Sprite name format for Dresser, e.g. sprPlatPlayerRun
	DresserSetupFormat(function(_entity, _state) {
		return $"spr{_entity}{_state}";
	});
	
	// @DRESSER: Sprite name format for Dresser4Dir and Dresser8Dir, e.g. sprTD8PlayerRunNE
	DresserSetupFormatDir(function(_entity, _state, _dir) {
		return $"spr{_entity}{_state}{_dir}";
	});
	
	// @DRESSER: Direction names used as {_dir} in sprite names, in macro index order
	// 4dir: DRESSER_4DIR_RIGHT, _UP, _LEFT, _DOWN
	DresserSetup4DirNames(["Right", "Up", "Left", "Down"]);
	
	// 8dir: DRESSER_8DIR_EAST to DRESSER_8DIR_SOUTH_EAST, in macro index order
	DresserSetup8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]);
	
	instance_create_depth(0, 0, -15000, objDemo);
}
