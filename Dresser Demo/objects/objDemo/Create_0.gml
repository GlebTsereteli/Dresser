EVENT_METHODS;

demos = [
	new Demo("Platformer", {
		roomRef: rmPlat,
		viewH: 430,
		info: "Side-view platformer character with one sprite per State.\nDresser picks the sprite, player code mirrors it left/right.",
		controls: ["[A/D]: Run", "[W/SPACE]: Jump (hold to jump higher)", "[S]: Drop from ledge, slide faster"],
		readouts: [
			new DemoReadout("Player", objPlatPlayer, function(_player) {
				return $"Get(\"{_player.fsm.Get()}\")";
			}),
		],
	}),
	new Demo("4-Directional", {
		roomRef: rm4D,
		viewH: 400,
		info: "Top-down 4-directional character with one sprite per State + Direction pair.",
		controls: ["[WASD]: Run", "[LMB]: Attack (press again to chain)"],
		readouts: [
			new DemoReadout("Player", obj4DPlayer, function(_player) {
				static _dirs = ["DRESSER_4DIR_RIGHT", "DRESSER_4DIR_UP", "DRESSER_4DIR_LEFT", "DRESSER_4DIR_DOWN"];
				return $"Get(\"{_player.fsm.Get()}\", {_dirs[_player.dir]})";
			}, 44),
		],
	}),
	new Demo("8-Directional", {
		roomRef: rm8D,
		viewH: 396,
		info: "Top-down 8-directional character with one sprite per State + Direction pair.\nDresser picks the Direction from an angle.",
		controls: ["[WASD]: Walk"],
		readouts: [
			new DemoReadout("Player", obj8DPlayer, function(_player) {
				return $"GetFromAngle(\"{_player.fsm.Get()}\", {round(_player.angle)})";
			}),
		],
	}),
	new Demo("Overhead", {
		roomRef: rmOverhead,
		viewH: 655,
		info: "Overhead shooter character with one sprite per State, rotated to the mouse.\nTorso and feet are 2 separate Dressers.",
		controls: ["[WASD]: Move", "[MOUSE]: Aim", "[LMB]: Shoot", "[RMB]: Melee", "[R]: Reload"],
		readouts: [
			new DemoReadout("Torso", objOverheadPlayer, function(_player) {
				return $"Get(\"{_player.fsm.Get()}\")";
			}),
			new DemoReadout("Feet", objOverheadPlayerFeet, function(_feet) {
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
