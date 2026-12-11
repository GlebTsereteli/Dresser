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
	return (keyboard_check(vk_space) or keyboard_check(ord("W")));
};
IsJumpBuffered = function() {
	return (jump.buffer.timer > 0);
};
IsJumpPressed = function() {
	return (keyboard_check_pressed(vk_space) or keyboard_check_pressed(ord("W")));
};
IsGrounded = function() {
	return place_meeting(x, y + 1, collider);
};

GetMoveInput = function() {
	return (keyboard_check(ord("D")) - keyboard_check(ord("A")));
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
