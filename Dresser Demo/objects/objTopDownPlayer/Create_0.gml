EVENT_METHODS;
EVENT_FSM;

keys = {
	left: ord("A"),
	right: ord("D"),
	up: ord("W"),
	down: ord("S"),
	attack: vk_space,
};
sprites = new Dresser4Dir("TopDownPlayer", fsm.GetNames()).Build();
collider = objTopDownWall;

runSpeed = 2;
attackQueued = false;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
dir = DRESSER_4DIR_DOWN;

fsm.Change(STATE_TOP_DOWN_IDLE);
