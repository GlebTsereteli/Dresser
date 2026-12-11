EVENT_METHODS;
EVENT_FSM;

keys = {
	left: ord("A"),
	right: ord("D"),
	up: ord("W"),
	down: ord("S"),
	jump: vk_space,
};
sprites = new Dresser("PlatformerPlayer", fsm.GetNames()).Build();
collider = objPlatformerWall;

runSpeed = 3;
jump = {
	speed: 6,
	cutSpeed: 2,
	buffer: {
		frames: 10,
		timer: 0,
	},
};
coyote = {
	frames: 10,
	timer: 0,
};
wall = {
	slideSpeed: 1,
	jump: {
		speedX: 3,
		speedY: 5,
	},
};
ledge = {
	reach: 4,
	x: 0,
	y: 0,
};
grav = 0.25;
maxFallSpeed = 6;

speedX = 0;
speedY = 0;
facing = 1;

fsm.Change(STATE_IDLE);
