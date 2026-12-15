EVENT_METHODS;
EVENT_FSM;

keys = {
	left: ord("A"),
	right: ord("D"),
	up: ord("W"),
	down: ord("S"),
	attack: vk_space,
};
collider = objTD4Wall;

// @DRESSER: 4-directional definition. Resolves sprTD4Player<State><Dir> sprites for every state + direction combination, e.g. sprTD4PlayerRunLeft
sprites = new Dresser4Dir("TD4Player", fsm.GetNames()).Build();

runSpeed = 2;
attackQueued = false;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
angle = 270;

// @DRESSER: Direction index, using the 4DIR macros
dir = DRESSER_4DIR_DOWN;

shadow = new TDShadow(30, 10);

fsm.Set(STATE_IDLE);
