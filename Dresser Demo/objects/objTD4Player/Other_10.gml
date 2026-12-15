/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(keys.right) - keyboard_check(keys.left);
	inputY = keyboard_check(keys.down) - keyboard_check(keys.up);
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
		dir = round(angle / 90) mod 4;
	}
};
UpdateSprite = function() {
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
	return keyboard_check_pressed(keys.attack);
};
