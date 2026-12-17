function player_movement(){
	if (!can_move) return;
	
	x += hsp;
	y += vsp;
	
	virtual_position = vec2(
		x + jump_offset.x,
		y + jump_offset.y
	);
	
	center_position = vec2(x, y - sprite_height / 2);
}