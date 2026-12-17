
hp = 100;
hit_time = 0;
fog_time = 0;
angle = 0;

hit = function(damage) {
	if (hit_time) return;
	hp -= damage;
	hit_time = 15;
	fog_time = 8;
	
	audio_play_sound(choose(snd_punch1, snd_punch2, snd_punch3), 0, false, 1, 0, random_range(0.90, 1.00));
	
	repeat (irandom(5)) {
		var pos = irandvec2(x, y, 2);
		var d = spawn(pos.x, pos.y, "Instances", Debree);
		d.color = choose(#4C2F26, #00ff00, #003600);
		var m = 0.8;
		
		d.vsp -= random_range(1.00, 3.00) * m;
		var h = 1.00;
		d.hsp = random_range(-h,h) * m;
	}
	
	if (hp <= 0) {
		inventory_add(Player.inventory, ItemID.WOOD, 4);
		instance_destroy();
	}
}
