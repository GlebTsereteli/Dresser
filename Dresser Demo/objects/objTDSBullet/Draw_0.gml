/// @desc Draw trail

var _length = min(tailLength, point_distance(xstart, ystart, x, y));
var _x = x - lengthdir_x(_length, dir);
var _y = y - lengthdir_y(_length, dir);
draw_line_width_color(_x, _y, x, y, width, #FF8A1F, #FFE9A8);
