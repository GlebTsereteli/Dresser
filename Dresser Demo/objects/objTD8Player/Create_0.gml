EVENT_METHODS;
EVENT_FSM;

keys = {
	left: ord("A"),
	right: ord("D"),
	up: ord("W"),
	down: ord("S"),
};
collider = objTD8Wall;

// @DRESSER: 8-directional definition. Resolves sprTD8Player<State><Dir> sprites for every state + direction combination, e.g. sprTD8PlayerRunNE
sprites = new Dresser8Dir("TD8Player", fsm.GetNames()).Build();

walkSpeed = 4.5;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
angle = 270;

shadow = new TDShadow(96, 30);

fsm.Set(STATE_IDLE);
