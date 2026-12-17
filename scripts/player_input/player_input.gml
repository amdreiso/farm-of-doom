function player_input(){
	if (!can_move) return;
	
	var map = Input.map;
	
	var dir = point_direction(
		0, 0,
		map.right - map.left,
		map.down - map.up,
	);
	var len = (map.right - map.left != 0 || map.down - map.up != 0);
	
	spd = default_spd;
	spd -= (is_jumping * jump_friction);
	
	hsp = lengthdir_x(spd * len, dir);
	vsp = lengthdir_y(spd * len, dir);
	
	// Jump
	if (keyboard_check_pressed(vk_space) && !is_jumping) {
		is_jumping = true;
		camera_shake(1, 1);
	}
}