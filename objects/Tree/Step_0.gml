
depth = -y;

fog_time = max(0, fog_time - 1);

if (hit_time) {
	hit_time = max(0, hit_time - 1);
	angle = sin(hit_time/2) * 5;
} else {
	angle = lerp(angle, 0, 0.1);
}
