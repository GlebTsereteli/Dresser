/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	sprite_index = sprites.Get(fsm.GetCurrent());
	image_index = 0;
});

#macro PLATFORMER_STATE_IDLE "Idle"
fsm.Add(PLATFORMER_STATE_IDLE, {
	Enter: function() {
		speedX = 0;
	},
	Update: function() {
		if (IsMoveHeld()) return fsm.Change(PLATFORMER_STATE_RUN);
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});

#macro PLATFORMER_STATE_RUN "Run"
fsm.Add(PLATFORMER_STATE_RUN, {
	Update: function() {
		MoveX();
		
		if (not IsMoveHeld()) return fsm.Change(PLATFORMER_STATE_IDLE);
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});

#macro PLATFORMER_STATE_JUMP "Jump"
fsm.Add(PLATFORMER_STATE_JUMP, {
	Enter: function() {
		speedY = -jumpSpeed;
	},
	
	Update: function() {
		MoveX();
		ApplyGravity();
		
		if (speedY >= 0) return fsm.Change(PLATFORMER_STATE_FALL);
	},
});

#macro PLATFORMER_STATE_FALL "Fall"
fsm.Add(PLATFORMER_STATE_FALL, {
	Update: function() {
		MoveX();
		ApplyGravity();
		
		TriggerLand();
	},
});
