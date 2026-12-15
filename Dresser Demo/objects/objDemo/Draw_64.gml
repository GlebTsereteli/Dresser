
draw_set_font(fntDemo);

// Title back
var _offset = 16;
var _padding = 12;
var _radius = 16;
var _color = c_black;

var _x1 = _offset;
var _y1 = _offset;
var _x2 = _x1 + string_width(DEMO.name) + _padding * 2;
var _y2 = _y1 + string_height(DEMO.name) + _padding * 2;
draw_set_alpha(0.5);
draw_roundrect_color_ext(_x1, _y1, _x2, _y2, _radius, _radius, _color, _color, false);
draw_set_alpha(1);

// Title
draw_text(_x1 + _padding, _y1 + _padding, DEMO.name);
