
function DemoInit() {
	randomize();
	font_enable_effects(fntDemo, true, {
		dropShadowEnable: true,
		dropShadowSoftness: 8,
		dropShadowOffsetX: 3,
		dropShadowOffsetY: 3,
		dropShadowColour: c_black,
		dropShadowAlpha: 0.75,
	});
	
	DresserFormat(function(_entity, _state) {
		return $"spr{_entity}{_state}";
	});
	DresserFormatDir(function(_entity, _state, _dir) {
		return $"spr{_entity}{_state}{_dir}";
	});
	DresserDirs4(["Right", "Up", "Left", "Down"]);
	
	instance_create_depth(0, 0, -15000, objDemo);
}
