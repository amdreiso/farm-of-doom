
enum PlayerState {
	IDLE,
	MOVE,
	FLY,
}

state = PlayerState.IDLE;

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

is_jumping = false;
jump_time = 80;
jump_tick = 0;
jump_friction = (default_spd / 5);
jump_offset = vec2();
jump_height = 10;

inventory = inventory_create(10);

// Weapon
hands = [WeaponID.PISTOL, WeaponID.PICKAXE];
hand_index = 1;

function player_draw_weapon() {
	if (is_jumping) return;
	
	var hand = hands[hand_index];
	if (hand == undefined) return;
	var weapon = WEAPON.Get(hand);
	var angle = point_direction(virtual_position.x, virtual_position.y, mouse_x, mouse_y);
	
	var yscl = 1;
	if (mouse_x < x) yscl = -1;
	
	draw_sprite_ext(
		weapon.components.sprite,
		0,
		virtual_position.x,
		virtual_position.y - sprite_height/2,
		scale, scale*yscl, angle, c_white, 1
	);
}

// Draw
angle = 0;
scale = 1;
xscale = 1;
yscale = 1;
