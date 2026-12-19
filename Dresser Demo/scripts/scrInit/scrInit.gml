
function DemoInit() {
	randomize();
	window_enable_borderless_fullscreen(true);
	
	// @DRESSER: Sprite name format for Dresser, e.g. sprPlatPlayerRun
	DresserSetupFormat(function(_entity, _state) {
		return $"spr{_entity}{_state}";
	});
	
	// @DRESSER: Sprite name format for Dresser4Dir and Dresser8Dir, e.g. spr8DPlayerRunNE
	DresserSetupFormatDir(function(_entity, _state, _dir) {
		return $"spr{_entity}{_state}{_dir}";
	});
	
	// @DRESSER: Direction names used as {_dir} in sprite names, in macro index order
	// 4DIR: DRESSER_4DIR_RIGHT, _UP, _LEFT, _DOWN
	DresserSetup4DirNames(["Right", "Up", "Left", "Down"]);
	
	// 8DIR: From DRESSER_8DIR_EAST to DRESSER_8DIR_SOUTH_EAST, in macro index order
	DresserSetup8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]);
	
	// Solid object all players and bullets collide with
	#macro COLLIDER global.collider
	COLLIDER = objWall;
	
	// Input keys for all demos
	#macro KEYS global.keys
	KEYS = {
		left: ord("A"),
		right: ord("D"),
		up: ord("W"),
		down: ord("S"),
		jump: vk_space,
		attack1: mb_left,
		attack2: mb_right,
		reload: ord("R"),
	};
	
	instance_create_depth(0, 0, -15000, objDemo);
}
