/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(KEYS.right) - keyboard_check(KEYS.left);
	inputY = keyboard_check(KEYS.down) - keyboard_check(KEYS.up);
};
Move = function(_speed) {
	if (not IsMoveHeld()) return Stop();
	
	angle = point_direction(0, 0, inputX, inputY);
	speedX = lengthdir_x(_speed, angle);
	speedY = lengthdir_y(_speed, angle);
};
Stop = function() {
	speedX = 0;
	speedY = 0;
};
UpdateSprite = function() {
	// @DRESSER: Get the sprite for the current state and direction by passing the angle
	sprite_index = sprites.GetFromAngle(fsm.Get(), angle);
};
UpdateMoveState = function() {
	var _state = IsMoveHeld() ? STATE_WALK : STATE_IDLE;
	if (fsm.Get() != _state) {
		fsm.Set(_state);
	}
};

// Status & Getters
IsMoveHeld = function() {
	return ((inputX != 0) or (inputY != 0));
};
