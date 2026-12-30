EVENT_METHODS;

demos = [
	new Demo("Platformer", {
		roomRef: rmPlat,
		viewH: 436,
		info: "Side-view platformer character with one sprite per State.\nDresser picks the sprite, player code mirrors it left/right.",
		controls: ["[A/D]: Run", "[W/SPACE]: Jump (hold to jump higher)", "[S]: Drop from ledge, slide faster"],
		readouts: [
			new DemoReadout("Player", objPlatPlayer, 63, function(_player) {
				return $"Get(\"{_player.fsm.Get()}\")";
			}),
		],
	}),
	new Demo("4-Directional", {
		roomRef: rm4D,
		viewH: 416,
		info: "Top-down 4-directional character with one sprite per State + Direction pair.",
		controls: ["[WASD]: Run", "[LMB]: Attack (press again to chain)"],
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
		info: "Top-down 8-directional character with one sprite per State + Direction pair.\nDresser picks the Direction from an angle.",
		controls: ["[WASD]: Walk"],
		readouts: [
			new DemoReadout("Player", obj8DPlayer, 140, function(_player) {
				return $"GetFromAngle(\"{_player.fsm.Get()}\", {round(_player.angle)})";
			}),
		],
	}),
	new Demo("Overhead", {
		roomRef: rmOverhead,
		viewH: 776,
		info: "Overhead shooter character with one sprite per State, rotated to the mouse.\nTorso and feet are 2 separate Dressers.",
		controls: ["[WASD]: Move", "[MOUSE]: Aim", "[LMB]: Shoot", "[RMB]: Melee", "[R]: Reload"],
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
