function player_movement(){
	x += hsp;
	y += vsp;
	
	virtual_position = vec2(
		x + jump_offset.x,
		y + jump_offset.y
	);
}