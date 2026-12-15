// feather ignore all

/// @ignore
function __Dresser(_class, _entity, _states) constructor {
	static Build = function() {
		__DRESSER_CATCH_BUILT;
		
		__Parse();
		__built = true;
		
		if (DRESSER_LOG_ENABLED) {
			__DresserLog($"{__messagePrefix}: Built {struct_names_count(__sprites)} states");
		}
		
		return self;
	};
	
	static GetAll = function() {
		__DRESSER_CATCH_UNBUILT;
		
		return variable_clone(__sprites);
	};
	
	#region __private
	
	/*@ignore*/ __entity = _entity;
	/*@ignore*/ __messagePrefix = $"{_class}(\"{_entity}\")";
	/*@ignore*/ __states = array_unique(_states);
	/*@ignore*/ __sprites = {};
	/*@ignore*/ __built = false;
	
	/// @ignore
	static __Parse = undefined;
	
	/// @ignore
	static __Error = function(_message) {
		__DresserError($"{__messagePrefix}: {_message}");
	};
	
	#endregion
}
