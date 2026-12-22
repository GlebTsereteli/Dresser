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
/// @url https://glebtsereteli.github.io/Dresser/api/dresser#constructor
function Dresser(_entity, _states) : __Dresser(_entity, _states) constructor {
	/// Sets the sprite to use in place of missing sprites. Overrides the global fallback set with `DresserSetupFallback()`.
	/// Must be called before `.Build()`.
	/// 
	/// @param {Asset.GMSprite} sprite The sprite to use in place of missing sprites.
	/// 
	/// @returns {Struct.Dresser}
	/// @self Dresser
	/// @url https://glebtsereteli.github.io/Dresser/api/dresser#fallback
	static Fallback = function(_sprite) {
		__DRESSER_SET_FALLBACK;
	};
	
	/// Parses sprites for all states. Missing sprites are replaced with the fallback sprite and logged.
	/// Must be called before getting any sprites.
	/// - - -
	/// Dressers are cached by entity. Later builds for the same entity skip parsing and reuse the first one's sprites.
	/// 
	/// @returns {Struct.Dresser}
	/// @self Dresser
	/// @url https://glebtsereteli.github.io/Dresser/api/dresser#build
	static Build = function() {
		__DRESSER_BUILD;
	};
	
	/// Returns the sprite for the given state. Errors if the state is unknown.
	/// 
	/// @param {String} state The state to get the sprite for.
	/// 
	/// @returns {Asset.GMSprite}
	/// @self Dresser
	/// @url https://glebtsereteli.github.io/Dresser/api/dresser#get
	static Get = function(_state) {
		__DRESSER_CATCH_UNBUILT;
		
		var _sprite = __sprites[$ _state];
		if (_sprite == undefined) {
			__ErrorState(_state);
		}
		
		return _sprite;
	};
	
	/// Returns a struct of all parsed sprites, keyed by state. The returned struct is a copy, so it is safe to modify.
	/// 
	/// @returns {Struct<Asset.GMSprite>}
	/// @self Dresser
	/// @url https://glebtsereteli.github.io/Dresser/api/dresser#getall
	static GetAll = function() {
		__DRESSER_GET_ALL;
	};
	
	#region __private
	
	/// @ignore
	static __Parse = function() {
		var _format = __DresserSystem().__format;
		if (_format == undefined) {
			__Error("No sprite name format set. Call DresserSetupFormat() before building.");
		}
		
		var _fallback = __DRESSER_GET_FALLBACK;
		var _missing = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i++];
			var _name = _format(__entity, _state);
			__DRESSER_FIND_SPRITE;
			__sprites[$ _state] = _sprite;
		}
		
		__ReportMissing(_missing, _fallback);
	};
	
	#endregion
}
