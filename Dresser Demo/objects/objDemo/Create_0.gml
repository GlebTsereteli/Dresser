EVENT_METHODS;

demos = [
	new Demo("Platformer", rmPlat),
	new Demo("Top-Down 4dir", rmTD4),
	new Demo("Top-Down 8dir", rmTD8),
];
index = 0;

#macro DEMO global.demo
DEMO = undefined;

Change(0);
