// feather ignore all

/// State-based Dresser. Parses sprites for the given entity and states, and distributes them by state.
/// Sprite names are resolved with the callback set in `DresserSetupFormat()`.
/// - - -
/// Call `.Build()` once to parse sprites. It must be called before `.Get()` can be used to retrieve them.
/// 
/// @param {String} entity The entity name passed to the format callback.
/// @param {Array<String>} states The state names to parse sprites for.
/// 
/// @returns {Struct.Dresser}
/// @url TODO
function Dresser(_entity, _states) : __Dresser(_entity, _states) constructor {
	/// Parses sprites for all states. Errors with a list of every missing sprite.
	/// Must be called before getting any sprites.
	/// - - -
	/// Definitions are cached by entity: later builds for the same entity skip parsing and return the first built definition.
	/// 
	/// @returns {Struct.Dresser}
	/// @self Dresser
	/// @url TODO
	static Build = function() {
		__DRESSER_BUILD;
	};
	
	/// Returns the sprite for the given state, or `undefined` if the state is unknown.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// 
	/// @returns {Asset.GMSprite, Undefined}
	/// @self Dresser
	/// @url TODO
	static Get = function(_state) {
		__DRESSER_CATCH_UNBUILT;
		
		return __sprites[$ _state];
	};
	
	/// Returns a struct of all parsed sprites, keyed by state. The returned struct is a copy, so it is safe to modify.
	/// 
	/// @returns {Struct<Asset.GMSprite>}
	/// @self Dresser
	/// @url TODO
	static GetAll = function() {
		__DRESSER_GET_ALL;
	};
	
	#region __private
	
	/// @ignore
	static __Parse = function() {
		var _format = __DresserSystem().format;
		if (_format == undefined) {
			__Error("No sprite name format set. Call DresserSetupFormat() before building.");
		}
		
		var _errors = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i++];
			var _label = _state;
			var _name = _format(__entity, _state);
			__DRESSER_FIND_SPRITE;
			if (_sprite != undefined) {
				__sprites[$ _state] = _sprite;
			}
		}
		
		__DRESSER_REPORT_ERRORS;
	};
	
	#endregion
}
