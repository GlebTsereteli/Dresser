/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	UpdateSprite();
	image_index = 0;
	image_speed = 1;
});

fsm.Add(STATE_IDLE, {
	Enter: Stop,
	Update: function() {
		if (TriggerActions()) return;
		if (IsMoveHeld()) return fsm.Set(STATE_MOVE);
	},
});
fsm.Add(STATE_MOVE, {
	Update: function() {
		Move();
		
		if (TriggerActions()) return;
		if (not IsMoveHeld()) return fsm.Set(STATE_IDLE);
	},
});
fsm.Add(STATE_SHOOT, {
	Enter: function() {
		gun.Fire();
	},
	Update: function() {
		Move();
		
		if (TriggerMelee() or TriggerShoot()) return;
		if (AnimEnd()) return FinishAction();
	},
});
fsm.Add(STATE_RELOAD, {
	Update: function() {
		Move();
		
		if (TriggerMelee()) return;
		if (AnimEnd()) {
			gun.Refill();
			return FinishAction();
		}
	},
});
fsm.Add(STATE_MELEE, {
	Update: function() {
		Move();
		
		if (AnimEnd()) return FinishAction();
	},
});
