// feather ignore all
// Docs: https://glebtsereteli.github.io/Dresser/api/macros

// Direction indices for Dresser4Dir().
// Indices run counterclockwise from Right in 90° steps, and match the order of the names set with DresserSetup4DirNames().
//
// Usually you'd pass a 0-3 value to .Get() or use .GetFromAngle().
// These exist for convenience when you need to pick a direction by name.
#macro DRESSER_4DIR_RIGHT		0 // 0°
#macro DRESSER_4DIR_UP			1 // 90°
#macro DRESSER_4DIR_LEFT		2 // 180°
#macro DRESSER_4DIR_DOWN		3 // 270°

// Direction indices for Dresser8Dir().
// Indices run counterclockwise from East in 45° steps, and match the order of the names set with DresserSetup8DirNames().
// 
// Usually you'd pass a 0-7 value to .Get() or use .GetFromAngle().
// These exist for convenience when you need to pick a direction by name.
#macro DRESSER_8DIR_EAST		0 // 0°
#macro DRESSER_8DIR_NORTH_EAST	1 // 45°
#macro DRESSER_8DIR_NORTH		2 // 90°
#macro DRESSER_8DIR_NORTH_WEST	3 // 135°
#macro DRESSER_8DIR_WEST		4 // 180°
#macro DRESSER_8DIR_SOUTH_WEST	5 // 225°
#macro DRESSER_8DIR_SOUTH		6 // 270°
#macro DRESSER_8DIR_SOUTH_EAST	7 // 315°
