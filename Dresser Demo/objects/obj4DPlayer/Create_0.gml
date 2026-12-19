EVENT_METHODS;
EVENT_FSM;

// @DRESSER: 4-directional definition. Resolves spr4DPlayer<State><Dir> sprites for every state + direction combination, e.g. spr4DPlayer<Run><Left>
sprites = new Dresser4Dir("4DPlayer", fsm.GetNames()).Build();

runSpeed = 2;
attackQueued = false;

inputX = 0;
inputY = 0;
speedX = 0;
speedY = 0;
angle = 270;

// @DRESSER: Direction index, using the 4DIR macros
dir = DRESSER_4DIR_DOWN;

shadow = new GroundShadow(30, 10);

fsm.Set(STATE_IDLE);
