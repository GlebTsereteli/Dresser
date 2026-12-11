EVENT_METHODS;
EVENT_FSM;

moveSpeed = 2;
jumpSpeed = 6;
grav = 0.25;
maxFallSpeed = 6;

speedX = 0;
speedY = 0;
facing = 1;

sprites = new Spritery("PlatformerPlayer", fsm.GetNames()).Build();

fsm.Change(PLATFORMER_STATE_IDLE);
