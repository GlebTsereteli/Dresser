/// @desc Methods

// Actions
MoveX = function() {
	var _input = GetMoveInput();
	speedX = _input * moveSpeed;
	if (_input != 0) {
		facing = _input;
	}
};
ApplyGravity = function() {
	speedY = min(speedY + grav, maxFallSpeed);
};
MoveCollide = function() {
	if (place_meeting(x + speedX, y, objPlatformerWall)) {
		while (not place_meeting(x + sign(speedX), y, objPlatformerWall)) {
			x += sign(speedX);
		}
		speedX = 0;
	}
	x += speedX;
	
	if (place_meeting(x, y + speedY, objPlatformerWall)) {
		while (not place_meeting(x, y + sign(speedY), objPlatformerWall)) {
			y += sign(speedY);
		}
		speedY = 0;
	}
	y += speedY;
};

// Triggers
TriggerJump = function() {
	if (not IsJumpPressed()) return false;
	
	fsm.Change(PLATFORMER_STATE_JUMP);
	
	return true;
};
TriggerFall = function() {
	if (IsGrounded()) return false;
	
	fsm.Change(PLATFORMER_STATE_FALL);
	
	return true;
};
TriggerLand = function() {
	if (not IsGrounded()) return false;
	
	fsm.Change(IsMoveHeld() ? PLATFORMER_STATE_RUN : PLATFORMER_STATE_IDLE);
	
	return true;
};

// Status & Getters
IsMoveHeld = function() {
	return (GetMoveInput() != 0);
};
IsJumpPressed = function() {
	return (keyboard_check_pressed(vk_space) or keyboard_check_pressed(ord("W")));
};
IsGrounded = function() {
	return place_meeting(x, y + 1, objPlatformerWall);
};

GetMoveInput = function() {
	return (keyboard_check(ord("D")) - keyboard_check(ord("A")));
};
