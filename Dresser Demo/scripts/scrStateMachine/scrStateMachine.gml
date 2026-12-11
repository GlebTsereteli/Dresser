
function StateMachine() constructor {
	owner = other;
	states = {};
	names = [];
	state = undefined;
	onEnter = Noop;
	
	static Enter = function(_func) {
		onEnter = method(owner, _func);
		
		return self;
	};
	static Add = function(_name, _state) {
		states[$ _name] = new State(_name, owner, _state);
		array_push(names, _name);
		
		return self;
	};
	
	static Change = function(_name) {
		if (state != undefined) {
			state.Leave();
		}
		
		state = states[$ _name];
		
		onEnter();
		state.Enter();
		
		return self;
	};
	static Update = function() {
		if (state != undefined) {
			state.Update();
		}
	};
	
	static GetCurrent = function() {
		return (is_undefined(state) ? undefined : state.name);
	};
	static GetNames = function() {
		return variable_clone(names);
	};
}
function State(_name, _owner, _events) constructor {
	name = _name;
	
	Enter = method(_owner, _events[$ "Enter"] ?? Noop);
	Leave = method(_owner, _events[$ "Leave"] ?? Noop);
	Update = method(_owner, _events[$ "Update"] ?? Noop);
}
