
depth = -y;

can_move = (!Paused && !instance_exists(Menu));
can_attack = (can_move && !is_jumping);

player_calculate_angular_force();
player_input();

player_handle_collisions();

player_movement();
player_handle_jump();

player_get_current_state();

if (keyboard_check_pressed(ord("E"))) {
	if (menu == noone) {
		menu = spawn(0, 0, 99999, Menu_Player);
		
	} else {
		if (instance_exists(menu)) then instance_destroy(menu);
		menu = noone;
		
	}
}

if (keyboard_check_pressed(ord("1"))) then hand_index = 0;
if (keyboard_check_pressed(ord("2"))) then hand_index = 1;
if (keyboard_check_pressed(ord("3"))) then hand_index = 2;
if (keyboard_check_pressed(ord("4"))) then hand_index = 3;
if (keyboard_check_pressed(ord("5"))) then hand_index = 4;
