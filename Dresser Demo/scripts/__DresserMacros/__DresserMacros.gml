// feather ignore all

#region Info

#macro __DRESSER_VERSION "v1.0.0" // major.minor.patch
#macro __DRESSER_DATE "202X.XX.XX" // year.month.day
#macro __DRESSER_NAME "Dresser"

#endregion
#region Internal

#macro __DRESSER_SYSTEM static __system = __DresserSystem();

#macro __DRESSER_CATCH_BUILT \
if (__built) { \
	if (DRESSER_LOG_ENABLED) { \
		__DresserLog($"{__messagePrefix}: Already built"); \
	} \
	return self; \
}

#macro __DRESSER_CATCH_UNBUILT \
if (not __built) { \
	__Error("Called before .Build()."); \
}

#endregion
