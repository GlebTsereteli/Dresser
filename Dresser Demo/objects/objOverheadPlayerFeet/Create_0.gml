EVENT_METHODS;

// @DRESSER: Resolves sprOverheadPlayerFeet<State> sprites for every state, e.g. sprOverheadPlayerFeet<Walk>
// Missing sprites are replaced with sprOverheadPlayerFeetFallback
var _states = [STATE_IDLE, STATE_WALK, STATE_STRAFE_LEFT, STATE_STRAFE_RIGHT];
sprites = new Dresser("OverheadPlayerFeet", _states).Fallback(sprOverheadPlayerFeetFallback).Build();

state = STATE_IDLE;

UpdateSprite();
