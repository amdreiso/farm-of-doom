function player_draw(){
	var shadow_scale = 1 + (jump_offset.y / jump_height)/2;
	draw_sprite_ext(sPlayer_Shadow, 0, x, y, shadow_scale, shadow_scale, 0, c_white, 1);
	
	angle = 0;
	if (hsp != 0) then xscale = sign(hsp);
	
	switch (state) {
		case PlayerState.IDLE: 
			sprite_index = sPlayer_Idle; 
			break;
			
		case PlayerState.FLY: 
			sprite_index = sPlayer_Fly; 
			angle = sin(current_time/70) * 5;
			break;
			
		case PlayerState.MOVE: 
			sprite_index = sPlayer_Move;
			break;
	}
	
	draw_sprite_ext(
		sprite_index, 
		image_index, 
		virtual_position.x, 
		virtual_position.y, 
		scale * xscale, scale, angle, image_blend, image_alpha
	);
}