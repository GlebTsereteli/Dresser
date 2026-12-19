/// @desc Methods

// Actions
Update = function() {
	static _GetState = function() {
		if (not owner.IsMoveHeld()) return STATE_IDLE;
		if (owner.IsMovingForward() or owner.IsMovingBackward()) return STATE_WALK;
		
		return ((owner.GetMoveDiff() > 0) ? STATE_STRAFE_LEFT : STATE_STRAFE_RIGHT);
	};
	
	x = owner.x;
	y = owner.y;
	image_angle = owner.aim;
	
	var _state = _GetState();
	if (_state != state) {
		state = _state;
		image_index = 0;
	}
	
	UpdateSprite();
	
	image_speed = owner.IsMovingBackward() ? -1 : 1;
};
UpdateSprite = function() {
	// @DRESSER: Get the legs sprite for the computed state
	sprite_index = sprites.Get(state);
};
