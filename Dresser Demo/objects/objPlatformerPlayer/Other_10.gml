/// @desc Methods

// Actions
MoveX = function(_speed = runSpeed) {
	var _input = GetMoveInput();
	speedX = _input * _speed;
	if (_input != 0) {
		facing = _input;
	}
};
UpdateCoyote = function() {
	coyote.timer = (IsGrounded() ? coyote.frames : max(coyote.timer - 1, 0));
};
UpdateJumpBuffer = function() {
	jump.buffer.timer = (IsJumpPressed() ? jump.buffer.frames : max(jump.buffer.timer - 1, 0));
};
ConsumeJump = function() {
	coyote.timer = 0;
	jump.buffer.timer = 0;
};
ApplyGravity = function(_maxSpeed = maxFallSpeed) {
	speedY = min(speedY + grav, _maxSpeed);
};
MoveCollide = function() {
	if (place_meeting(x + speedX, y, collider)) {
		while (not place_meeting(x + sign(speedX), y, collider)) {
			x += sign(speedX);
		}
		speedX = 0;
	}
	x += speedX;
	
	if (place_meeting(x, y + speedY, collider)) {
		while (not place_meeting(x, y + sign(speedY), collider)) {
			y += sign(speedY);
		}
		speedY = 0;
	}
	y += speedY;
};

// Triggers
TriggerJump = function() {
	if (not IsJumpBuffered()) return false;
	
	fsm.Change(STATE_JUMP);
	
	return true;
};
TriggerWallSlide = function() {
	if (IsGrounded()) return false;
	if (speedY <= 0) return false;
	
	var _dir = GetWallDir();
	if (_dir == 0) return false;
	if (GetMoveInput() == -_dir) return false;

	fsm.Change(STATE_WALL_SLIDE);
	
	return true;
};
TriggerWallJump = function() {
	if (not IsJumpBuffered()) return false;
	
	fsm.Change(STATE_WALL_JUMP);
	
	return true;
};
TriggerLedgeGrab = function() {
	static _FindLedge = function() {
		static _walls = ds_list_create();
		
		var _offsetY = y - bbox_top;
		var _climbX = bbox_right + 1 - bbox_left;
		
		var _handY = bbox_top;
		
		ds_list_clear(_walls);
		var _n = instance_place_list(x + facing * ledge.reach, y + speedY, collider, _walls, true);
		
		for (var _i = 0; _i < _n; _i++) {
			var _ledgeY = _walls[| _i].bbox_top;
			if ((_ledgeY <= _handY) or (_ledgeY > _handY + speedY)) continue;
			
			var _hangX = x;
			var _hangY = _ledgeY + _offsetY;
			repeat (ledge.reach) {
				if (place_meeting(_hangX + facing, _hangY, collider)) break;
				_hangX += facing;
			}
			if (place_meeting(_hangX, _hangY, collider)) continue;
			if (place_meeting(_hangX + facing * _climbX, _ledgeY, collider)) continue;
			
			ledge.x = _hangX;
			ledge.y = _ledgeY;
			
			return true;
		}
		
		return false;
	};
	
	if (speedY < 0) return false;
	if (GetMoveInput() == -facing) return false;
	if (IsDropHeld()) return false;
	
	if (not _FindLedge()) return false;
	
	fsm.Change(STATE_LEDGE_HANG);
	
	return true;
};
TriggerFall = function() {
	if (IsGrounded()) return false;
	
	fsm.Change(STATE_FALL);
	
	return true;
};
TriggerLand = function() {
	if (not IsGrounded()) return false;
	
	fsm.Change(GetMoveState());
	
	return true;
};

// Status & Getters
IsMoveHeld = function() {
	return (GetMoveInput() != 0);
};
IsJumpHeld = function() {
	return (keyboard_check(keys.jump) or keyboard_check(keys.up));
};
IsJumpBuffered = function() {
	return (jump.buffer.timer > 0);
};
IsJumpPressed = function() {
	return (keyboard_check_pressed(keys.jump) or keyboard_check_pressed(keys.up));
};
IsDropHeld = function() {
	return keyboard_check(keys.down);
};
IsDropPressed = function() {
	return keyboard_check_pressed(keys.down);
};
IsGrounded = function() {
	return place_meeting(x, y + 1, collider);
};

GetMoveInput = function() {
	return (keyboard_check(keys.right) - keyboard_check(keys.left));
};
GetMovePressed = function() {
	return (keyboard_check_pressed(keys.right) - keyboard_check_pressed(keys.left));
};
GetMoveState = function() {
	return (IsMoveHeld() ? STATE_RUN : STATE_IDLE);
};
GetWallDir = function() {
	static _Check = function(_x) {
		return (position_meeting(_x, bbox_top, collider) and position_meeting(_x, bbox_bottom, collider));
	};
	
	if (_Check(bbox_right + 1)) return 1;
	if (_Check(bbox_left - 1)) return -1;
	
	return 0;
};
