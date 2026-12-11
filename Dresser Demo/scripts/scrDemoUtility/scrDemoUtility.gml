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
