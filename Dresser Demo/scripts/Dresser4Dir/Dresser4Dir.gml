// feather ignore all

/// Directional Dresser with `4` directions (see `DRESSER_4DIR_*` macros). Parses sprites for the given entity, states and directions, and distributes them by state and direction.
/// Sprite names are resolved with the callback set in `DresserSetupFormatDir()` and the direction names set in `DresserSetup4DirNames()`.
/// - - -
/// Call `.Build()` once to parse sprites. It must be called before `.Get()` or `.GetFromAngle()` can be used to retrieve them.
/// 
/// @param {String} entity The entity name passed to the format callback.
/// @param {Array<String>} states The state names to parse sprites for.
/// 
/// @returns {Struct.Dresser4Dir}
/// @url TODO
function Dresser4Dir(_entity, _states) : __DresserDir(_entity, _states, 4) constructor {
	/// Parses sprites for all states and directions. Errors with a list of every missing sprite.
	/// Must be called before getting any sprites.
	/// - - -
	/// Definitions are cached by entity: later builds for the same entity skip parsing and return the first built definition.
	/// 
	/// @returns {Struct.Dresser4Dir}
	/// @self Dresser4Dir
	/// @url TODO
	static Build = function() {
		__DRESSER_BUILD;
	};
	
	/// Returns the sprite for the given state and direction, or `undefined` if the state is unknown.
	/// See the `DRESSER_4DIR_*` macros for named direction values.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// @param {Real} dir The direction index to get the sprite for. Must be in the `0-3` range.
	/// 
	/// @returns {Asset.GMSprite, Undefined}
	/// @self Dresser4Dir
	/// @url TODO
	static Get = function(_state, _dir) {
		__DRESSER_DIR_GET;
	};
	
	/// Returns the sprite for the given state and the direction closest to the given angle, or `undefined` if the state is unknown.
	/// Angles follow the `DRESSER_4DIR_*` layout: `0` is right, increasing counterclockwise.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// @param {Real} angle The angle in degrees to find the closest direction for.
	/// 
	/// @returns {Asset.GMSprite, Undefined}
	/// @self Dresser4Dir
	/// @url TODO
	static GetFromAngle = function(_state, _angle) {
		__DRESSER_DIR_GET_FROM_ANGLE;
	};
	
	/// Returns a struct of all parsed sprites, keyed by state. Each value is an array of sprites in direction index order (see the `DRESSER_4DIR_*` macros).
	/// The returned struct is a copy, so it is safe to modify.
	/// 
	/// @returns {Struct<Array<Asset.GMSprite>>}
	/// @self Dresser4Dir
	/// @url TODO
	static GetAll = function() {
		__DRESSER_GET_ALL;
	};
}
