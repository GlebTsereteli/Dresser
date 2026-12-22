// feather ignore all

if (DRESSER_LOG_ENABLED) {
	__DresserLog($"You're using {__DRESSER_NAME} {__DRESSER_VERSION} ({__DRESSER_DATE}) by Gleb Tsereteli");
}

if (not sprite_exists(__DRESSER_FALLBACK)) {
	__DresserError("Sprites are getting removed from your game.\nTurn off \"Automatically remove unused assets when compiling\" in Game Options.");
}
