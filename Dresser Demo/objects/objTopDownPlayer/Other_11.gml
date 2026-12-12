/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	sprite_index = sprites.Get(fsm.GetCurrent(), dir);
	image_index = 0;
	image_speed = 1;
});

#macro STATE_TOP_DOWN_IDLE "Idle"
fsm.Add(STATE_TOP_DOWN_IDLE, {
	Enter: function() {
		Stop();
	},
	
	Update: function() {
		if (TriggerAttack()) return;
		if (IsMoveHeld()) return fsm.Change(STATE_TOP_DOWN_RUN);
	},
});

#macro STATE_TOP_DOWN_RUN "Run"
fsm.Add(STATE_TOP_DOWN_RUN, {
	Update: function() {
		Move();
		
		if (TriggerAttack()) return;
		if (not IsMoveHeld()) return fsm.Change(STATE_TOP_DOWN_IDLE);
	},
});

#macro STATE_TOP_DOWN_ATTACK_1 "Attack1"
fsm.Add(STATE_TOP_DOWN_ATTACK_1, {
	Enter: AttackEnter,
	
	Update: function() {
		AttackUpdate(STATE_TOP_DOWN_ATTACK_2);
	},
});

#macro STATE_TOP_DOWN_ATTACK_2 "Attack2"
fsm.Add(STATE_TOP_DOWN_ATTACK_2, {
	Enter: AttackEnter,
	
	Update: function() {
		AttackUpdate(STATE_TOP_DOWN_ATTACK_1);
	},
});
