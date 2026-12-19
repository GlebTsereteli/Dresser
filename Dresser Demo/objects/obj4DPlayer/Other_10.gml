/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(KEYS.right) - keyboard_check(KEYS.left);
	inputY = keyboard_check(KEYS.down) - keyboard_check(KEYS.up);
};
Move = function() {
	if (not IsMoveHeld()) return Stop();
	
	UpdateDir();
	speedX = lengthdir_x(runSpeed, angle);
	speedY = lengthdir_y(runSpeed, angle);
};
Stop = function() {
	speedX = 0;
	speedY = 0;
};
UpdateDir = function() {
	if (IsMoveHeld()) {
		angle = point_direction(0, 0, inputX, inputY);
		
		// @DRESSER: Snap the angle to a 4DIR macro index (0 = RIGHT, 1 = UP, 2 = LEFT, 3 = DOWN)
		dir = round(angle / 90) mod 4;
	}
};
UpdateSprite = function() {
	// @DRESSER: Get the sprite for the current state and direction
	sprite_index = sprites.Get(fsm.Get(), dir);
};
AttackEnter = function() {
	Stop();
	UpdateDir();
	attackQueued = false;
};
AttackUpdate = function(_nextAttackState) {
	if (IsAttackPressed()) {
		attackQueued = true;
	}
	
	if (AnimEnd()) {
		if (attackQueued) return fsm.Set(_nextAttackState);
		return fsm.Set(IsMoveHeld() ? STATE_RUN : STATE_IDLE);
	}
};

// Triggers
TriggerAttack = function() {
	if (not IsAttackPressed()) return false;
	
	fsm.Set(STATE_ATTACK_1);
	
	return true;
};

// Status & Getters
IsMoveHeld = function() {
	return ((inputX != 0) or (inputY != 0));
};
IsAttackPressed = function() {
	return (mouse_check_button_pressed(KEYS.attack1) and not is_mouse_over_debug_overlay());
};
