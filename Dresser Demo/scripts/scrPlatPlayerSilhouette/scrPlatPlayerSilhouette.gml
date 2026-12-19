
function PlatPlayerSilhouette(_owner) constructor {
	owner = _owner;
	offsetX = -5;
	offsetY = 2;
	alpha = 0.3;
	color = #1A0E13;
	
	var _layer = layer_get_id("Silhouette");
	layer_script_begin(_layer, method(self, function() {
		if ((event_type != ev_draw) or (event_number != 0)) return;
		
		gpu_set_fog(true, color, 0, 1);
		with (owner) {
			draw_sprite_ext(sprite_index, image_index, x + other.offsetX, y + other.offsetY, image_xscale * facing, image_yscale, image_angle, c_white, other.alpha);
		}
		gpu_set_fog(false, c_white, 0, 1);
	}));
}
