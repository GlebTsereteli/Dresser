EVENT_METHODS;
EVENT_FSM;

// @DRESSER: Resolves sprTDSPlayer<State> sprites, e.g. sprTDSPlayer<Reload>. No directions: the sprite is drawn rotated to the aim angle
sprites = new Dresser("TDSPlayer", fsm.GetNames()).Build();

moveSpeed = 9;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
aim = 270;

shadow = new TDShadow(240, 240);
feet = instance_create_depth(x, y, depth + 1, objTDSPlayerFeet, { owner: id });
gun = new TDSGun();

fsm.Set(STATE_IDLE);
