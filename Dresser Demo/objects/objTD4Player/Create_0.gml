EVENT_METHODS;
EVENT_FSM;

keys = {
	left: ord("A"),
	right: ord("D"),
	up: ord("W"),
	down: ord("S"),
	attack: vk_space,
};
sprites = new Dresser4Dir("TD4Player", fsm.GetNames()).Build();
collider = objTD4Wall;

runSpeed = 2;
attackQueued = false;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
angle = 270;
dir = DRESSER_4DIR_DOWN;

shadow = new TDShadow(30, 10);

fsm.Set(STATE_IDLE);
