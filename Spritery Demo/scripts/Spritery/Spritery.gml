// feather ignore all

function Spritery(_entity) constructor {
	static States = function(_states) {
		__SPRITERY_CATCH_BUILT;
		
		__states = array_unique(_states);
		
		return self;
	};
	
	static Build = function() {
		__SPRITERY_CATCH_BUILT;
		
		__ParseSprites();
		__built = true;
		
		if (SPRITERY_LOG_ENABLED) {
			__SpriteryLog($"{__messagePrefix}: Built {struct_names_count(__sprites)} states");
		}
		
		return self;
	};
	
	static Get = function(_state) {
		__SPRITERY_CATCH_UNBUILT;
		
		return __sprites[$ _state];
	};
	
	static GetAll = function() {
		__SPRITERY_CATCH_UNBUILT;
		
		return variable_clone(__sprites);
	};
	
	#region __private
	
	__SPRITERY_SYSTEM;
	
	/*@ignore*/ __entity = _entity;
	/*@ignore*/ __messagePrefix = $"Spritery(\"{_entity}\")";
	/*@ignore*/ __states = [];
	/*@ignore*/ __sprites = {};
	/*@ignore*/ __built = false;
	
	/// @ignore
	static __ParseSprites = function() {
		var _format = __system.format;
		if (_format == undefined) {
			__Error("No sprite name format set. Call SpriteryFormat() before building.");
		}
		
		var _errors = [];
		var _i = 0; repeat (array_length(__states)) {
			var _state = __states[_i];
			var _name = _format(__entity, _state);
			
			var _asset = asset_get_index(_name);
			if (_asset == -1) {
				array_push(_errors, $"{_state}: \"{_name}\" not found.");
			}
			else if (asset_get_type(_name) != asset_sprite) {
				array_push(_errors, $"{_state}: \"{_name}\" is not a sprite.");
			}
			else {
				__sprites[$ _state] = _asset;
			}
			_i++;
		}
		
		var _errorsN = array_length(_errors);
		if (_errorsN > 0) {
			__Error($"{_errorsN} sprite issue{(_errorsN > 1) ? "s" : ""}:\n- " + string_join_ext("\n- ", _errors));
		}
	};
	
	/// @ignore
	static __Error = function(_message) {
		__SpriteryError($"{__messagePrefix}: {_message}");
	};
	
	#endregion
}
