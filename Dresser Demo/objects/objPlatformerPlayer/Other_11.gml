/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	sprite_index = sprites.Get(fsm.GetCurrent());
	image_index = 0;
	image_speed = 1;
});

#macro STATE_IDLE "Idle"
fsm.Add(STATE_IDLE, {
	Enter: function() {
		speedX = 0;
	},
	Update: function() {
		if (IsMoveHeld()) return fsm.Change(GetMoveState());
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});

#macro STATE_RUN "Run"
fsm.Add(STATE_RUN, {
	Update: function() {
		MoveX();
		
		if (GetMoveState() != STATE_RUN) return fsm.Change(GetMoveState());
		if (TriggerJump()) return;
		if (TriggerFall()) return;
	},
});

#macro STATE_JUMP "Jump"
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
		
		if (speedY >= 0) return fsm.Change(STATE_JUMP_FALL);
	},
});

#macro STATE_JUMP_FALL "JumpFall"
fsm.Add(STATE_JUMP_FALL, {
	Update: function() {
		MoveX();
		ApplyGravity();
		
		if (TriggerLand()) return;
		if (TriggerLedgeGrab()) return;
		if (TriggerWallSlide()) return;
		if (AnimEnd()) return fsm.Change(STATE_FALL);
	},
});

#macro STATE_FALL "Fall"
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

#macro STATE_WALL_SLIDE "WallSlide"
fsm.Add(STATE_WALL_SLIDE, {
	Enter: function() {
		speedX = 0;
		facing = GetWallDir();
	},

	Update: function() {
		ApplyGravity(wall.slideSpeed);

		if (TriggerLand()) return;
		if (TriggerWallJump()) return;
		if (GetWallDir() != facing) return fsm.Change(STATE_FALL);
		if (GetMoveInput() == -facing) return fsm.Change(STATE_FALL);
	},
});

#macro STATE_WALL_JUMP "WallJump"
fsm.Add(STATE_WALL_JUMP, {
	Enter: function() {
		facing = -facing;
		speedX = facing * wall.jump.speedX;
		speedY = -wall.jump.speedY;
		ConsumeJump();
	},
	
	Update: function() {
		ApplyGravity();
		AnimStopOnEnd();
		
		if (GetWallDir() == facing) return fsm.Change(STATE_WALL_SLIDE);
		if (speedY < 0) return;
		if (TriggerLedgeGrab()) return;
		if (TriggerWallSlide()) return;
		
		return fsm.Change(STATE_JUMP_FALL);
	},
});

#macro STATE_LEDGE_HANG "LedgeHang"
fsm.Add(STATE_LEDGE_HANG, {
	Enter: function() {
		speedX = 0;
		speedY = 0;
		x = ledge.x;
		y = ledge.y + (bbox_bottom - bbox_top);
		ConsumeJump();
	},
	
	Update: function() {
		if (IsJumpHeld() or (GetMovePressed() == facing)) return fsm.Change(STATE_LEDGE_CLIMB);
		if (IsDropPressed() or (GetMoveInput() == -facing)) return fsm.Change(STATE_FALL);
	},
});

#macro STATE_LEDGE_CLIMB "LedgeClimb"
fsm.Add(STATE_LEDGE_CLIMB, {
	Enter: function() {
		ConsumeJump();
	},
	
	Update: function() {
		if (not AnimEnd()) return;
		
		x += facing * (bbox_right + 1 - bbox_left);
		y = ledge.y;
		
		return fsm.Change(GetMoveState());
	},
});
