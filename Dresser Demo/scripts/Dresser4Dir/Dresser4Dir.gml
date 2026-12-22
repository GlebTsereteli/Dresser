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
/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#constructors
function Dresser4Dir(_entity, _states) : __DresserDir(_entity, _states, 4) constructor {
	/// Sets the sprite to use in place of missing sprites. Overrides the global fallback set with `DresserSetupFallback()`.
	/// Must be called before `.Build()`.
	/// 
	/// @param {Asset.GMSprite} sprite The sprite to use in place of missing sprites.
	/// 
	/// @returns {Struct.Dresser4Dir}
	/// @self Dresser4Dir
	/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#fallback
	static Fallback = function(_sprite) {
		__DRESSER_SET_FALLBACK;
	};
	
	/// Parses sprites for all states and directions. Missing sprites are replaced with the fallback sprite and logged.
	/// Must be called before getting any sprites.
	/// - - -
	/// Dressers are cached by entity. Later builds for the same entity skip parsing and reuse the first one's sprites.
	/// 
	/// @returns {Struct.Dresser4Dir}
	/// @self Dresser4Dir
	/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#build
	static Build = function() {
		__DRESSER_BUILD;
	};
	
	/// Returns the sprite for the given state and direction. Errors if the state is unknown.
	/// See the `DRESSER_4DIR_*` macros for named direction values.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// @param {Real} dir The direction index to get the sprite for. Must be in the `0-3` range.
	/// 
	/// @returns {Asset.GMSprite}
	/// @self Dresser4Dir
	/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#get
	static Get = function(_state, _dir) {
		__DRESSER_DIR_GET;
	};
	
	/// Returns the sprite for the given state and the direction closest to the given angle. Errors if the state is unknown.
	/// Angles follow the `DRESSER_4DIR_*` layout: `0` is right, increasing counterclockwise.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// @param {Real} angle The angle in degrees to find the closest direction for.
	/// 
	/// @returns {Asset.GMSprite}
	/// @self Dresser4Dir
	/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#getfromangle
	static GetFromAngle = function(_state, _angle) {
		__DRESSER_DIR_GET_FROM_ANGLE;
	};
	
	/// Returns a struct of all parsed sprites, keyed by state. Each value is an array of sprites in direction index order (see the `DRESSER_4DIR_*` macros).
	/// The returned struct is a copy, so it is safe to modify.
	/// 
	/// @returns {Struct<Array<Asset.GMSprite>>}
	/// @self Dresser4Dir
	/// @url https://glebtsereteli.github.io/Dresser/api/dresserDir#getall
	static GetAll = function() {
		__DRESSER_GET_ALL;
	};
}
