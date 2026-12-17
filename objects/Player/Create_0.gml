
enum PlayerState {
	IDLE,
	MOVE,
	FLY,
}

state = PlayerState.IDLE;
reach = 6;
can_move = true;
can_attack = true;

// Camera
cam = spawn(x, y, 0, Camera);
cam.target = self;

// Movement
default_spd = 1;
spd = default_spd;
hsp = 0;
vsp = 0;
knockback = vec2();
virtual_position = vec2();
center_position = vec2();

is_jumping = false;
jump_time = 80;
jump_tick = 0;
jump_friction = (default_spd / 10);
jump_offset = vec2();
jump_height = 10;

function player_handle_collisions() {
	collision_set(Collision);
	
	
	
	// Axe Collision	
	var slot = inventory_get(inventory, hand_index);
	
	if (slot && slot.itemID == ItemID.AXE && can_attack) {
		var hx = center_position.x + lengthdir_x(reach, mouse_angle);
		var hy = center_position.y + lengthdir_y(reach, mouse_angle);
		var hinst = collision_circle(hx, hy, 4, Tree, false, false);
	
		if (hinst != noone && angular_force > 30.0) {
			hinst.hit(15);
			camera_shake(0.5, 1);
			angular_force = 0;
		}
	}
}

// Inventory
inventory = inventory_create(15);
inventory_add(inventory, ItemID.AXE, 1);
inventory_add(inventory, ItemID.SHOTGUN, 1);

function player_draw_hotbar_gui() {
	var amt = 5;
	for (var i = 0; i < amt; i++) {
		var slot = inventory_get(inventory, i);
		var spacing = 1.1;
		var size = 80;
		var ii = i - amt/2;
		var xx = (WIDTH / 2) + (ii * (size * spacing));
		var yy = (HEIGHT - size * spacing / 2);
		rect(xx, yy, size, size, #181818, false);
		
		if (slot) {
			var item = ITEM.Get(slot.itemID);
			var scale = size / 18;
			draw_sprite_ext(item.components.icon, 0, xx, yy, scale, scale, 0, c_white, 1);
			ALIGN_BOTTOM_RIGHT;
			draw_text(xx + size/2 - 1, yy+size/2, slot.amount);
		}
		
		if (i == hand_index) {
			rect(xx, yy, size, size, #ffffff, true, 1, 25);
		}
	}
}

function player_handle_placing_materials() {
	if (!can_move) return;
	if (!place_meeting(x, y, Region_Build)) return;
	
	var slot = inventory_get(inventory, hand_index);
	if (!slot) return;
	
	var item = ITEM.Get(slot.itemID);
	if (item.components.type != ItemType.MATERIAL) return;
	
	var spr = item.components.sprite;
	
	var mx = floor(mouse_x / 8);
	var my = floor(mouse_y / 8);
	
	var mousein = false;
	with (Region_Build) mousein = mouse_box_collision();
	
	if (mousein) {
		if (mouse_check_button(mb_right)) {
			var xx = mx - floor(Region_Build.x / 8);
			var yy = my - floor(Region_Build.y / 8);
			if (!Region_Build.map[# xx, yy]) {
				Region_Build.map[# xx, yy] = spr;
				inventory_remove(inventory, slot.itemID, 1);
			}
		}
		
		draw_sprite_ext(spr, 0, mx*8, my*8, 1, 1, 0, c_white, 1);
	}
}

// Menu
menu = noone;

// Weapon
hand_index = 0;
mouse_angle = 0;
angular_force = 0;
weapon_yscale = 1;

function player_calculate_angular_force() {
	if (!can_move) return;
	if (distance_to_point(mouse_x, mouse_y) < 6) return;
	
	if (mouse_x < x) {
		weapon_yscale = -1;
	} else {
		weapon_yscale = 1;
	}
	
	var prev_mouse_angle = mouse_angle;
	mouse_angle = point_direction(virtual_position.x, virtual_position.y, mouse_x, mouse_y);
	angular_force = abs(angle_difference(prev_mouse_angle, mouse_angle));
}

function player_draw_item() {
	if (is_jumping) return;
	
	var hand = inventory_get(inventory, hand_index);
	if (!hand) return;
	var item = ITEM.Get(hand.itemID);
	
	if (!item.components.show_in_hand) return;
	
	var spr = item.components.sprite;
	
	if (spr != -1) then draw_sprite_ext(
		spr,
		0,
		virtual_position.x,
		virtual_position.y - sprite_height/2,
		scale, scale * weapon_yscale, mouse_angle, c_white, 1
	);
}

// Draw
angle = 0;
scale = 1;
xscale = 1;
yscale = 1;

function player_get_current_state() {
	state = PlayerState.IDLE;

	if (is_jumping) {
		state = PlayerState.FLY;
	}
	else if (hsp != 0 || vsp != 0) {
		state = PlayerState.MOVE;
	}
}
