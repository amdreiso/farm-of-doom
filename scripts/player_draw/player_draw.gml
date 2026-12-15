function player_draw(){
	var shadow_scale = 1 + (jump_offset.y / jump_height)/2;
	draw_sprite_ext(sPlayer_Shadow, 0, x, y, shadow_scale, shadow_scale, 0, c_white, 1);
	
	draw_sprite_ext(
		sprite_index, 
		image_index, 
		virtual_position.x, 
		virtual_position.y, 
		scale, scale, image_angle, image_blend, image_alpha
	);
}