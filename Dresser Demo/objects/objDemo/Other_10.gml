/// @desc Methods

Change = function(_index) {
	index = Mod2(_index, array_length(demos));
	DEMO = demos[index];
	room_goto(DEMO.roomRef);
	
	interface.Refresh();
	
	window_set_caption($"{__DRESSER_NAME} {__DRESSER_VERSION} ({__DRESSER_DATE}) Demo: {DEMO.name}");
};
