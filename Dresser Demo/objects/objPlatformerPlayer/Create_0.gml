EVENT_METHODS;
EVENT_FSM;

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
grav = 0.25;
maxFallSpeed = 6;

speedX = 0;
speedY = 0;
facing = 1;

collider = objPlatformerWall;

sprites = new Dresser("PlatformerPlayer", fsm.GetNames()).Build();

fsm.Change(STATE_IDLE);
