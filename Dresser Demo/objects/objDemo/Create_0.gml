EVENT_METHODS;

demos = [
	new Demo("Platformer", rmPlatformer),
	new Demo("Top-Down 4dir", rmTopDown4),
	new Demo("Top-Down 8dir", rmTopDown8),
];
index = 0;

#macro DEMO global.demo
DEMO = undefined;

Change(0);
