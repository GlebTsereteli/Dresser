EVENT_METHODS;

// @DRESSER: Resolves sprOverheadPlayerFeet<State> sprites, driven by computed states
var _states = [STATE_IDLE, STATE_WALK, STATE_STRAFE_LEFT, STATE_STRAFE_RIGHT];
sprites = new Dresser("OverheadPlayerFeet", _states).Build();

state = STATE_IDLE;

UpdateSprite();
