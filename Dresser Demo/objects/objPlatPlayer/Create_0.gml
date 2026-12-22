EVENT_METHODS;
EVENT_FSM;

// @DRESSER: Resolves sprPlatPlayer<State> sprites for every state, e.g. sprPlatPlayer<Run>
// Missing sprites are replaced with sprPlatPlayerFallback
sprites = new Dresser("PlatPlayer", fsm.GetNames()).Fallback(sprPlatPlayerFallback).Build();

runSpeed = 3;
grav = 0.25;
maxFallSpeed = 6;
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
wallSlide = {
	speed: 1,
	fastSpeed: 3,
};
wallJump = {
	speedX: 3,
	speedY: 5,
};
ledge = {
	reach: 4,
	x: 0,
	y: 0,
};

inputX = 0;
speedX = 0;
speedY = 0;
facing = 1;

silhouette = new PlatPlayerSilhouette(id);

fsm.Set(STATE_IDLE);
