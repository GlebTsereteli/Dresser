// feather ignore all

function DresserSetupFormat(_callback) {
	__DresserSystem().format = __DresserValidateFormat(_callback, "DresserSetupFormat()");
}

function DresserSetupFormatDir(_callback) {
	__DresserSystem().formatDir = __DresserValidateFormat(_callback, "DresserSetupFormatDir()");
}

function DresserSetup4DirNames(_names) {
	__DresserSystem().dirNames4 = __DresserValidateDirNames(_names, 4, "DresserSetup4DirNames()");
}

function DresserSetup8DirNames(_names) {
	__DresserSystem().dirNames8 = __DresserValidateDirNames(_names, 8, "DresserSetup8DirNames()");
}
