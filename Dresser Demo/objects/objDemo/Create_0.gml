EVENT_METHODS;

demos = [
	new Demo("Platformer", rmPlat),
	new Demo("4-Directional", rm4D),
	new Demo("8-Directional", rm8D),
	new Demo("Overhead", rmOverhead),
];
index = 0;

#macro DEMO global.demo
DEMO = undefined;

Change(0);
