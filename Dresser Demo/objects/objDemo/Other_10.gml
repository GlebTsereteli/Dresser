/// @desc Methods

Change = function(_index) {
	index = _index;
	DEMO = demos[index];
	room_goto(DEMO.roomRef);
	
	window_set_caption($"{__DRESSER_NAME} {__DRESSER_VERSION} ({__DRESSER_DATE}) Demo: {DEMO.name}");
};
