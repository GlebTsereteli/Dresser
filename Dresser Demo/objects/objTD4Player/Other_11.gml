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
		if (TriggerAttack()) return;
		if (IsMoveHeld()) return fsm.Set(STATE_RUN);
	},
});
fsm.Add(STATE_RUN, {
	Update: function() {
		Move();
		
		if (TriggerAttack()) return;
		if (not IsMoveHeld()) return fsm.Set(STATE_IDLE);
	},
});
fsm.Add(STATE_ATTACK_1, {
	Enter: AttackEnter,
	Update: function() {
		AttackUpdate(STATE_ATTACK_2);
	},
});
fsm.Add(STATE_ATTACK_2, {
	Enter: AttackEnter,
	Update: function() {
		AttackUpdate(STATE_ATTACK_1);
	},
});
