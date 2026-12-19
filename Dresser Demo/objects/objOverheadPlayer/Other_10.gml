/// @desc Methods

// Actions
UpdateInput = function() {
	inputX = keyboard_check(KEYS.right) - keyboard_check(KEYS.left);
	inputY = keyboard_check(KEYS.down) - keyboard_check(KEYS.up);
};
UpdateAim = function() {
	var _dist = max(point_distance(x, y, mouse_x, mouse_y), gun.muzzleX);
	aim = point_direction(x, y, mouse_x, mouse_y) + darcsin(gun.muzzleY / _dist);
};
Move = function() {
	if (not IsMoveHeld()) return Stop();
	
	var _angle = GetMoveDir();
	speedX = lengthdir_x(moveSpeed, _angle);
	speedY = lengthdir_y(moveSpeed, _angle);
};
Stop = function() {
	speedX = 0;
	speedY = 0;
};
UpdateSprite = function() {
	// @DRESSER: Get the sprite for the current state
	sprite_index = sprites.Get(fsm.Get());
};

// Triggers
TriggerActions = function() {
	return (TriggerMelee() or TriggerShoot() or TriggerReload());
};
TriggerShoot = function() {
	if (not IsShootPressed()) return false;
	
	fsm.Set(gun.IsEmpty() ? STATE_RELOAD : STATE_SHOOT);
	
	return true;
};
TriggerReload = function() {
	if (not IsReloadPressed() or gun.IsFull()) return false;
	
	fsm.Set(STATE_RELOAD);
	
	return true;
};
TriggerMelee = function() {
	if (not IsMeleePressed()) return false;
	
	fsm.Set(STATE_MELEE);
	
	return true;
};
FinishAction = function() {
	fsm.Set(gun.IsEmpty() ? STATE_RELOAD : (IsMoveHeld() ? STATE_MOVE : STATE_IDLE));
};

// Status & Getters
IsMoveHeld = function() {
	return ((inputX != 0) or (inputY != 0));
};
IsMovingForward = function() {
	return (IsMoveHeld() and (abs(GetMoveDiff()) <= 45));
};
IsMovingBackward = function() {
	return (IsMoveHeld() and (abs(GetMoveDiff()) >= 135));
};
IsShootPressed = function() {
	return (mouse_check_button_pressed(KEYS.attack1) and not is_mouse_over_debug_overlay());
};
IsMeleePressed = function() {
	return (mouse_check_button_pressed(KEYS.attack2) and not is_mouse_over_debug_overlay());
};
IsReloadPressed = function() {
	return keyboard_check_pressed(KEYS.reload);
};

GetMoveDir = function() {
	return point_direction(0, 0, inputX, inputY);
};
GetMoveDiff = function() {
	return angle_difference(GetMoveDir(), aim);
};
