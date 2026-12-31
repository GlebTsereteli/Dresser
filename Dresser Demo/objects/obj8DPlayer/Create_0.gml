EVENT_METHODS;
EVENT_FSM;

// @DRESSER: 8-directional Dresser. Resolves spr8DPlayer<State><Dir> sprites for every state + direction pair, e.g. spr8DPlayer<Walk><NE>
// Missing sprites are replaced with spr8DPlayerFallback
sprites = new Dresser8Dir("8DPlayer", fsm.GetNames()).Fallback(spr8DPlayerFallback).Build();

walkSpeed = 4.5;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
angle = 270;

shadow = new GroundShadow(96, 30);

fsm.Set(STATE_IDLE);
