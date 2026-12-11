// feather ignore all

#macro EVENT_METHODS event_user(0)
#macro EVENT_FSM event_user(1)

function Demo(_name, _room) constructor {
	name = _name;
	roomRef = _room;
}

function Noop() {}
function Mod2(_dividend, _divisor) {
    return (_dividend - floor(_dividend / _divisor) * _divisor);
}

function AnimEnd() {
	var _spriteSpeed = sprite_get_speed(sprite_index);
	if (_spriteSpeed == 0) return true;
	
	var _speed = image_speed / (game_get_speed(gamespeed_fps) / _spriteSpeed);
	return ((image_index + _speed) >= image_number);
}

function AnimStop() {
	image_index = image_number - 1;
	image_speed = 0;
}
function AnimStopOnEnd() {
	if (AnimEnd()) {
		AnimStop();
	}
}
