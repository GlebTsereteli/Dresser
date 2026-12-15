// feather ignore all

function TDShadow(_width, _height) constructor {
	owner = other.id;
	sprite = sprShadow;
	scaleX = _width / sprite_get_width(sprite);
	scaleY = _height / sprite_get_height(sprite);
	color = c_black;
	alpha = 0.35;
	
	var _layer = layer_get_id("Shadow");
	layer_script_begin(_layer, method(self, function() {
		if ((event_type != ev_draw) or (event_number != 0)) return;
		
		var _filter = gpu_get_texfilter();
		gpu_set_texfilter(true);
		draw_sprite_ext(sprite, 0, owner.x, owner.y, scaleX, scaleY, 0, color, alpha);
		gpu_set_texfilter(_filter);
	}));
}
