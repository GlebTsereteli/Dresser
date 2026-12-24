EVENT_METHODS;

demos = [
	new Demo("Platformer", {
		roomRef: rmPlat,
		viewH: 436,
		info: "A side-view platformer character with one sprite per state.\nDresser picks the sprite, the player makes it face left or right.",
		controls: ["Run [A/D]", "Jump [W/SPACE] (hold to jump higher)", "Drop from ledge / Slide faster [S]"],
		readouts: [
			new DemoReadout("Player", objPlatPlayer, 63, function(_player) {
				return $"Get(\"{_player.fsm.Get()}\")";
			}),
		],
	}),
	new Demo("4-Directional", {
		roomRef: rm4D,
		viewH: 416,
		info: "A top-down character with one sprite per state and direction,\nusing 4 directions.",
		controls: ["Run [WASD]", "Attack [LMB] (press again to chain)"],
		readouts: [
			new DemoReadout("Player", obj4DPlayer, 154, function(_player) {
				static _dirs = ["DRESSER_4DIR_RIGHT", "DRESSER_4DIR_UP", "DRESSER_4DIR_LEFT", "DRESSER_4DIR_DOWN"];
				return $"Get(\"{_player.fsm.Get()}\", {_dirs[_player.dir]})";
			}),
		],
	}),
	new Demo("8-Directional", {
		roomRef: rm8D,
		viewH: 448,
		info: "A top-down character with one sprite per state and direction,\nusing 8 directions. Dresser picks the direction from an angle.",
		controls: ["Walk [WASD]"],
		readouts: [
			new DemoReadout("Player", obj8DPlayer, 140, function(_player) {
				return $"GetFromAngle(\"{_player.fsm.Get()}\", {round(_player.angle)})";
			}),
		],
	}),
	new Demo("Overhead", {
		roomRef: rmOverhead,
		viewH: 776,
		info: "An overhead shooter character with one sprite per state, rotated\nto the aim angle. Torso and feet are 2 separate definitions.",
		controls: ["Move [WASD]", "Aim [MOUSE]", "Shoot [LMB]", "Melee [RMB]", "Reload [R]"],
		readouts: [
			new DemoReadout("Torso", objOverheadPlayer, 204, function(_player) {
				return $"Get(\"{_player.fsm.Get()}\")";
			}),
			new DemoReadout("Feet", objOverheadPlayerFeet, 204, function(_feet) {
				return $"Get(\"{_feet.state}\")";
			}),
		],
	}),
];
index = 0;
interface = new DemoInterface();

#macro DEMO global.demo
DEMO = undefined;

Change(0);
