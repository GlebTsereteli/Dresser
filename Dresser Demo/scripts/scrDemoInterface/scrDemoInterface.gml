// feather ignore all

function DemoInterface() constructor {
	owner = other;
	view = undefined;
	visible = true;
	selectedIndex = 0;
	
	show_debug_overlay(false, true, 2, 0.9);
	
	static Refresh = function() {
		selectedIndex = owner.index;
		
		if (view != undefined) {
			dbg_view_delete(view);
			view = undefined;
		}
		if (not visible) return;
		
		var _pad = 8;
		view = dbg_view($"{__DRESSER_NAME} {__DRESSER_VERSION} Demo", true, _pad, _pad + 19, 552, DEMO.viewH);
		
		// Selection
		var _size = 19;
		dbg_section("Demo Selection");
		
		static _indices = array_create_ext(array_length(owner.demos), function(_i) { return _i; });
		static _names = array_map(owner.demos, function(_demo) { return _demo.name; });
		dbg_drop_down(ref_create(self, "selectedIndex"), _indices, _names, "Demo");
		
		dbg_same_line();
		dbg_button("-", function() {
			owner.Change(owner.index - 1);
		}, _size, _size);
		dbg_same_line();
		dbg_button("+", function() {
			owner.Change(owner.index + 1);
		}, _size, _size);
		
		DEMO.InitDbg();
	};
	static Update = function() {
		if (keyboard_check_pressed(vk_tab)) {
			visible = not is_debug_overlay_open();
			if (visible) {
				Refresh();
			}
			else {
				show_debug_overlay(false);
			}
		}
		if (selectedIndex != owner.index) {
			owner.Change(selectedIndex);
		}
	};
}
function Demo(_name, _config) constructor {
	name = _name;
	roomRef = _config.roomRef;
	viewH = _config.viewH;
	info = _config.info;
	controls = _config.controls;
	readouts = _config.readouts;
	
	static InitDbg = function() {
		dbg_section("Info");
		dbg_text(info);
		dbg_text_separator("Controls");
		array_foreach(controls, function(_control) {
			dbg_text($"- {_control}");
		});
		
		dbg_section("Dresser");
		array_foreach(readouts, function(_readout, _i) {
			if (_i > 0) {
				dbg_text("");
			}
			_readout.InitDbg();
		});
	};
	static Update = function() {
		array_foreach(readouts, function(_readout) {
			_readout.Update();
		});
	};
}
function DemoReadout(_name, _object, _getCall, _cropSize = undefined) constructor {
	name = _name;
	object = _object;
	GetCall = _getCall;
	cropSize = _cropSize;
	
	call = "";
	sprite = {
		index: -1,
		frame: 0,
		text: "",
	};
	
	static InitDbg = function() {
		static _size = 120;
		
		dbg_text_separator(name);
		dbg_watch(ref_create(self, "call"), "Call");
		dbg_watch(ref_create(sprite, "text"), "Sprite");
		
		dbg_sprite_button(Noop, ref_create(sprite, "index"), ref_create(sprite, "frame"), _size, _size);
	};
	static Update = function() {
		static _GetPreview = function(_sprite, _cropSize) {
			static _cache = {};
			
			var _key = sprite_get_name(_sprite);
			var _preview = _cache[$ _key];
			if (_preview != undefined) return _preview;
			
			var _left = 0;
			var _top = 0;
			var _w = sprite_get_width(_sprite);
			var _h = sprite_get_height(_sprite);
			var _size = max(_w, _h);
			
			// Crop
			if (_cropSize != undefined) {
				_left = sprite_get_bbox_left(_sprite);
				_top = sprite_get_bbox_top(_sprite);
				_w = sprite_get_bbox_right(_sprite) - _left + 1;
				_h = sprite_get_bbox_bottom(_sprite) - _top + 1;
				_size = max(_w, _h, _cropSize);
			}
			
			// Center on a square canvas
			var _x = floor((_size - _w) / 2) - _left + sprite_get_xoffset(_sprite);
			var _y = floor((_size - _h) / 2) - _top + sprite_get_yoffset(_sprite);
			var _surf = surface_create(_size, _size);
			
			for (var _i = 0; _i < sprite_get_number(_sprite); _i++) {
				surface_set_target(_surf);
				draw_clear(#22436B);
				draw_sprite(_sprite, _i, _x, _y);
				surface_reset_target();
				
				if (_i == 0) {
					_preview = sprite_create_from_surface(_surf, 0, 0, _size, _size, false, false, 0, 0);
				}
				else {
					sprite_add_from_surface(_preview, _surf, 0, 0, _size, _size, false, false);
				}
			}
			
			surface_free(_surf);
			_cache[$ _key] = _preview;
			
			return _preview;
		};
		
		if (not instance_exists(object)) return;
		
		call = GetCall(object);
		
		var _sprite = object.sprite_index;
		var _frame = floor(object.image_index);
		sprite.index = _GetPreview(_sprite, cropSize);
		sprite.frame = _frame;
		sprite.text = $"{sprite_get_name(_sprite)} ({_frame + 1}/{object.image_number})";
	};
}
