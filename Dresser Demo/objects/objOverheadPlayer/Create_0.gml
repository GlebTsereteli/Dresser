EVENT_METHODS;
EVENT_FSM;

// @DRESSER: Resolves sprOverheadPlayer<State> sprites for every state, e.g. sprOverheadPlayer<Reload>
// Missing sprites are replaced with sprOverheadPlayerFallback
sprites = new Dresser("OverheadPlayer", fsm.GetNames()).Fallback(sprOverheadPlayerFallback).Build();

moveSpeed = 9;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
aim = 270;

shadow = new GroundShadow(240, 240);
feet = instance_create_depth(x, y, depth + 1, objOverheadPlayerFeet, { owner: id });
gun = new OverheadGun();

fsm.Set(STATE_IDLE);
