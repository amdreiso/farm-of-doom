function player_handle_jump(){
	if (is_jumping) {
		scale = lerp(scale, 1.33, 0.2);
		jump_offset.y = lerp(jump_offset.y, -jump_height, 0.1);
		
		jump_tick ++;
		if (jump_tick >= jump_time) {
			jump_tick = 0;
			is_jumping = false;
		}
		
		
	} else {
		scale = lerp(scale, 1, 0.2);
		jump_offset.y = lerp(jump_offset.y, 0, 0.3);
		
	}
}