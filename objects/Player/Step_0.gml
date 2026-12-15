
depth = -y;

player_input();
collision_set(Collision);
player_movement();
player_handle_jump();

state = PlayerState.IDLE;

if (is_jumping) {
	state = PlayerState.FLY;
}
else if (hsp != 0 || vsp != 0) {
	state = PlayerState.MOVE;
}
