/// @desc Move & hit walls

if (hit) {
	instance_destroy();
	exit;
}

var _nextX = x + velX;
var _nextY = y + velY;

var _hit = CollisionLinePoint(x, y, _nextX, _nextY, COLLIDER, true, true);
hit = (_hit != undefined);
if (hit) {
	_nextX = _hit.x;
	_nextY = _hit.y;
}

x = _nextX;
y = _nextY;
