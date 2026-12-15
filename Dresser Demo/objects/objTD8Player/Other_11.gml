/// @desc State Machine

fsm = new StateMachine();
fsm.Enter(function() {
	UpdateSprite();
	image_index = 0;
	image_speed = 1;
});

fsm.Add(STATE_IDLE, {
	Enter: Stop,
	Update: UpdateMoveState,
});
fsm.Add(STATE_WALK, {
	Update: function() {
		Move(walkSpeed);
		UpdateMoveState();
	},
});
