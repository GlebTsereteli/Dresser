/// @desc Methods

Change = function(_index) {
	index = _index;
	DEMO = demos[index];
	room_goto(DEMO.roomRef);
	
	window_set_caption($"{__SPRITERY_NAME} {__SPRITERY_VERSION} ({__SPRITERY_DATE}) Demo: {DEMO.name}");
};
