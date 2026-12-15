// feather ignore all

/// Original function by YellowAfterlife: https://yal.cc/gamemaker-collision-line-point/
function CollisionLinePoint(_x1, _y1, _x2, _y2, _obj, _prec, _notMe) {
	var _inst = collision_line(_x1, _y1, _x2, _y2, _obj, _prec, _notMe);
	if (_inst == noone) return undefined;
	
	var _hitX = _x2;
	var _hitY = _y2;
	var _t0 = 0;
	var _t1 = 1;
	repeat (ceil(log2(max(point_distance(_x1, _y1, _x2, _y2), 1))) + 1) {
		var _t = (_t0 + _t1) / 2;
		var _fromX = lerp(_x1, _x2, _t0);
		var _fromY = lerp(_y1, _y2, _t0);
		var _toX = lerp(_x1, _x2, _t);
		var _toY = lerp(_y1, _y2, _t);
		
		var _newInst = collision_line(_fromX, _fromY, _toX, _toY, _obj, _prec, _notMe);
		if (_newInst != noone) {
			_inst = _newInst;
			_hitX = _toX;
			_hitY = _toY;
			_t1 = _t;
		}
		else {
			_t0 = _t;
		}
	}
	
	return {
		inst: _inst,
		x: _hitX,
		y: _hitY,
	};
}
