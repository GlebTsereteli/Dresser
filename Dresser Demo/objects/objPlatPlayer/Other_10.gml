/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(KEYS.right) - keyboard_check(KEYS.left);
};
MoveX = function(_speed = runSpeed) {
	speedX = inputX * _speed;
	if (inputX != 0) {
		facing = inputX;
	}
};
UpdateCoyote = function() {
	coyote.timer = (IsGrounded() ? coyote.frames : max(coyote.timer - 1, 0));
};
UpdateJumpBuffer = function() {
	jump.buffer.timer = IsJumpPressed() ? jump.buffer.frames : max(jump.buffer.timer - 1, 0);
};
ConsumeJump = function() {
	coyote.timer = 0;
	jump.buffer.timer = 0;
};
ApplyGravity = function(_maxSpeed = maxFallSpeed) {
	speedY = min(speedY + grav, _maxSpeed);
};
MoveCollide = function() {
	if (place_meeting(x + speedX, y, COLLIDER)) {
		while (not place_meeting(x + sign(speedX), y, COLLIDER)) {
			x += sign(speedX);
		}
		speedX = 0;
	}
	x += speedX;
	
	if (place_meeting(x, y + speedY, COLLIDER)) {
		while (not place_meeting(x, y + sign(speedY), COLLIDER)) {
			y += sign(speedY);
		}
		speedY = 0;
	}
	y += speedY;
};

// Triggers
TriggerJump = function() {
	if (not IsJumpBuffered()) return false;
	
	fsm.Set(STATE_JUMP);
	
	return true;
};
TriggerWallSlide = function() {
	if (IsGrounded()) return false;
	if (speedY <= 0) return false;
	
	var _dir = GetWallDir();
	if (_dir == 0) return false;
	if (inputX == -_dir) return false;
	
	fsm.Set(STATE_WALL_SLIDE);
	
	return true;
};
TriggerWallJump = function() {
	if (not IsJumpBuffered()) return false;
	
	fsm.Set(STATE_WALL_JUMP);
	
	return true;
};
TriggerLedgeGrab = function() {
	static _FindLedge = function() {
		static _walls = ds_list_create();
		
		var _offsetY = y - bbox_top;
		var _climbX = bbox_right + 1 - bbox_left;
		
		ds_list_clear(_walls);
		var _n = instance_place_list(x + facing * ledge.reach, y + speedY, COLLIDER, _walls, true);
		
		for (var _i = 0; _i < _n; _i++) {
			var _ledgeY = _walls[| _i].bbox_top;
			if ((_ledgeY <= bbox_top) or (_ledgeY > bbox_top + speedY)) continue;
			
			var _hangX = x;
			var _hangY = _ledgeY + _offsetY;
			repeat (ledge.reach) {
				if (place_meeting(_hangX + facing, _hangY, COLLIDER)) break;
				_hangX += facing;
			}
			if (place_meeting(_hangX, _hangY, COLLIDER)) continue;
			if (place_meeting(_hangX + facing * _climbX, _ledgeY, COLLIDER)) continue;
			
			ledge.x = _hangX;
			ledge.y = _ledgeY;
			
			return true;
		}
		
		return false;
	};
	
	if (speedY < 0) return false;
	if (inputX == -facing) return false;
	if (IsDropHeld()) return false;
	
	if (not _FindLedge()) return false;
	
	fsm.Set(STATE_LEDGE_HANG);
	
	return true;
};
TriggerFall = function() {
	if (IsGrounded()) return false;
	
	fsm.Set(STATE_FALL);
	
	return true;
};
TriggerLand = function() {
	if (not IsGrounded()) return false;
	
	fsm.Set(GetMoveState());
	
	return true;
};

// Status & Getters
IsMoveHeld = function() {
	return (inputX != 0);
};
IsJumpHeld = function() {
	return (keyboard_check(KEYS.jump) or keyboard_check(KEYS.up));
};
IsJumpBuffered = function() {
	return (jump.buffer.timer > 0);
};
IsJumpPressed = function() {
	return (keyboard_check_pressed(KEYS.jump) or keyboard_check_pressed(KEYS.up));
};
IsDropHeld = function() {
	return keyboard_check(KEYS.down);
};
IsDropPressed = function() {
	return keyboard_check_pressed(KEYS.down);
};
IsGrounded = function() {
	return place_meeting(x, y + 1, COLLIDER);
};

GetMovePressed = function() {
	return (keyboard_check_pressed(KEYS.right) - keyboard_check_pressed(KEYS.left));
};
GetMoveState = function() {
	return (IsMoveHeld() ? STATE_RUN : STATE_IDLE);
};
GetWallDir = function() {
	static _Check = function(_x) {
		return (position_meeting(_x, bbox_top, COLLIDER) and position_meeting(_x, bbox_bottom, COLLIDER));
	};
	
	if (_Check(bbox_right + 1)) return 1;
	if (_Check(bbox_left - 1)) return -1;
	
	return 0;
};
