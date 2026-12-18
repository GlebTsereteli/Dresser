/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	// @DRESSER: Get the sprite for the current state
	sprite_index = sprites.Get(fsm.Get());
	
	image_index = 0;
	image_speed = 1;
});

fsm.Add(STATE_IDLE, {
	Enter: function() {
		speedX = 0;
	},
	Update: function() {
		if (IsMoveHeld()) return fsm.Set(GetMoveState());
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});
fsm.Add(STATE_RUN, {
	Update: function() {
		MoveX();
		
		if (GetMoveState() != STATE_RUN) return fsm.Set(GetMoveState());
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});
fsm.Add(STATE_JUMP, {
	Enter: function() {
		speedY = -jump.speed;
		ConsumeJump();
	},
	Update: function() {
		MoveX();
		ApplyGravity();
		
		// Variable jump height
		if (not IsJumpHeld()) {
			speedY = max(speedY, -jump.cutSpeed);
		}
		
		AnimStopOnEnd();
		
		if (speedY >= 0) return fsm.Set(STATE_JUMP_FALL);
	},
});
fsm.Add(STATE_JUMP_FALL, {
	Update: function() {
		MoveX();
		ApplyGravity();
		
		if (TriggerLand()) return;
		if (TriggerLedgeGrab()) return;
		if (TriggerWallSlide()) return;
		if (AnimEnd()) return fsm.Set(STATE_FALL);
	},
});
fsm.Add(STATE_FALL, {
	Update: function() {
		MoveX();
		ApplyGravity();
		
		if ((coyote.timer > 0) and TriggerJump()) return;
		if (TriggerLand()) return;
		if (TriggerLedgeGrab()) return;
		if (TriggerWallSlide()) return;
	},
});
fsm.Add(STATE_WALL_SLIDE, {
	Enter: function() {
		speedX = 0;
		facing = GetWallDir();
	},
	Update: function() {
		ApplyGravity(IsDropHeld() ? wallSlide.fastSpeed : wallSlide.speed);
		
		if (TriggerLand()) return;
		if (TriggerWallJump()) return;
		if (GetWallDir() != facing) return fsm.Set(STATE_FALL);
		if (inputX == -facing) return fsm.Set(STATE_FALL);
	},
});
fsm.Add(STATE_WALL_JUMP, {
	Enter: function() {
		facing = -facing;
		speedX = facing * wallJump.speedX;
		speedY = -wallJump.speedY;
		ConsumeJump();
	},
	Update: function() {
		ApplyGravity();
		AnimStopOnEnd();
		
		if (GetWallDir() == facing) return fsm.Set(STATE_WALL_SLIDE);
		if (speedY < 0) return;
		if (TriggerLedgeGrab()) return;
		if (TriggerWallSlide()) return;
		
		return fsm.Set(STATE_JUMP_FALL);
	},
});
fsm.Add(STATE_LEDGE_HANG, {
	Enter: function() {
		speedX = 0;
		speedY = 0;
		x = ledge.x;
		y = ledge.y + (bbox_bottom - bbox_top);
		ConsumeJump();
	},
	Update: function() {
		if (IsJumpHeld() or (GetMovePressed() == facing)) return fsm.Set(STATE_LEDGE_CLIMB);
		if (inputX == -facing) return fsm.Set(STATE_FALL);
		if (IsDropPressed()) return fsm.Set((GetWallDir() == facing) ? STATE_WALL_SLIDE : STATE_FALL);
	},
});
fsm.Add(STATE_LEDGE_CLIMB, {
	Enter: function() {
		ConsumeJump();
	},
	Update: function() {
		if (not AnimEnd()) return;
		
		x += facing * (bbox_right + 1 - bbox_left);
		y = ledge.y;
		
		return fsm.Set(GetMoveState());
	},
});
