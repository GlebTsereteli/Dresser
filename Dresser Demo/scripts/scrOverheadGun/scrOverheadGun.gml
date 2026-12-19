// feather ignore all

function OverheadGun() constructor {
	owner = other.id;
	
	ammoMax = 12;
	ammo = ammoMax;
	
	muzzleX = 128;
	muzzleY = 42;
	bulletSpeed = 48;
	spread = 2;
	
	flash = 0;
	flashDuration = 3;
	
	// Core
	static Update = function() {
		flash = max(flash - 1, 0);
	};
	static Draw = function() {
		if (flash <= 0) return;
		
		var _radius = 14 + 8 * (flash / flashDuration);
		gpu_set_blendmode(bm_add);
		draw_circle_color(GetMuzzleX(), GetMuzzleY(), _radius, #FFE9A8, #FF8A1F, false);
		gpu_set_blendmode(bm_normal);
	};
	
	// Actions
	static Fire = function() {
		ammo--;
		flash = flashDuration;
		
		var _x = GetMuzzleX();
		var _y = GetMuzzleY();
		if (collision_line(owner.x, owner.y, _x, _y, COLLIDER, true, true) != noone) return;
		
		var _aim = owner.aim + random_range(-spread, spread);
		instance_create_layer(_x, _y, owner.layer, objOverheadBullet, {
			dir: _aim,
			velX: lengthdir_x(bulletSpeed, _aim),
			velY: lengthdir_y(bulletSpeed, _aim),
		});
	};
	static Refill = function() {
		ammo = ammoMax;
	};
	
	// Status & Getters
	static IsEmpty = function() {
		return (ammo == 0);
	};
	static IsFull = function() {
		return (ammo == ammoMax);
	};
	
	static GetMuzzleX = function() {
		return (owner.x + lengthdir_x(muzzleX, owner.aim) + lengthdir_x(muzzleY, owner.aim - 90));
	};
	static GetMuzzleY = function() {
		return (owner.y + lengthdir_y(muzzleX, owner.aim) + lengthdir_y(muzzleY, owner.aim - 90));
	};
}
