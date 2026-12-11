
if (keyboard_check_pressed(vk_f11)) {
	window_set_fullscreen(not window_get_fullscreen());
}

var _input = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
if (_input != 0) {
	Change(Mod2(index + _input, array_length(demos)));
}
