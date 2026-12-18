// feather ignore all

/// @ignore
function __Dresser(_entity, _states) constructor {
	#region __private
	
	/*@ignore*/ __entity = _entity;
	/*@ignore*/ __states = array_unique(_states);
	/*@ignore*/ __sprites = {};
	/*@ignore*/ __built = false;
	
	/// @ignore
	static __Parse = undefined;
	
	/// @ignore
	static __GetMessagePrefix = function() {
		return $"{instanceof(self)}(\"{__entity}\")";
	};
	
	/// @ignore
	static __Error = function(_message) {
		__DresserError($"{__GetMessagePrefix()}: {_message}");
	};
	
	#endregion
}
