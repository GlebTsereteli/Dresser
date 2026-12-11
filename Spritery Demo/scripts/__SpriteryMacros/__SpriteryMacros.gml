// feather ignore all

#region Info

#macro __SPRITERY_VERSION "v1.0.0" // major.minor.patch
#macro __SPRITERY_DATE "202X.XX.XX" // year.month.day
#macro __SPRITERY_NAME "Spritery"

#endregion
#region Internal

#macro __SPRITERY_SYSTEM static __system = __SpriterySystem();

#macro __SPRITERY_CATCH_BUILT \
if (__built) { \
	if (SPRITERY_LOG_ENABLED) { \
		__SpriteryLog($"{__messagePrefix}: Already built"); \
	} \
	return self; \
}

#macro __SPRITERY_CATCH_UNBUILT \
if (not __built) { \
	__Error("Called before .Build()."); \
}

#endregion
