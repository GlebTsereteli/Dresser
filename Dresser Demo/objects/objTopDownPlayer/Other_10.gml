/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(keys.right) - keyboard_check(keys.left);
	inputY = keyboard_check(keys.down) - keyboard_check(keys.up);
};
Move = function() {
	if (not IsMoveHeld()) return Stop();
	
	var _dir = point_direction(0, 0, inputX, inputY);
	speedX = lengthdir_x(runSpeed, _dir);
	speedY = lengthdir_y(runSpeed, _dir);
	UpdateDir();
};
Stop = function() {
	speedX = 0;
	speedY = 0;
};
UpdateDir = function() {
	if (IsMoveHeld()) {
		var _angle = point_direction(0, 0, inputX, inputY);
		dir = round(_angle / 90) mod 4;
	}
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
		return fsm.Change(attackQueued ? _nextAttackState : GetMoveState());
	}
};

// Triggers
TriggerAttack = function() {
	if (not IsAttackPressed()) return false;
	
	fsm.Change(STATE_TOP_DOWN_ATTACK_1);
	
	return true;
};

// Status & Getters
IsMoveHeld = function() {
	return ((inputX != 0) or (inputY != 0));
};
IsAttackPressed = function() {
	return keyboard_check_pressed(keys.attack);
};

GetMoveState = function() {
	return (IsMoveHeld() ? STATE_TOP_DOWN_RUN : STATE_TOP_DOWN_IDLE);
};
