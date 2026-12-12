// feather ignore all

function DresserFormat(_callback) {
	__DRESSER_SYSTEM;
	__system.format = _callback;
}

function DresserFormatDir(_callback) {
	__DRESSER_SYSTEM;
	__system.formatDir = _callback;
}

function DresserDirs4(_names) {
	__DRESSER_SYSTEM;
	__system.dirNames4 = __DresserValidateDirNames(_names, 4, "DresserDirs4");
}

function DresserDirs8(_names) {
	__DRESSER_SYSTEM;
	__system.dirNames8 = __DresserValidateDirNames(_names, 8, "DresserDirs8");
}
