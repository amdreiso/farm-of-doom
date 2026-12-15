
repeat (amount) {
	var xx = x + irandom(sprite_width);
	var yy = y + irandom(sprite_height);
	//if (instance_place(xx, yy, all) != noone) continue;
	spawn(xx, yy, 0, target);
}

instance_destroy();
