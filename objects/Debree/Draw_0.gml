vsp += 0.08;
x += hsp;
y += vsp;
draw_sprite_ext(sPixel, image_index, x, y, 1, 1, 0, color, 1);
lifetime = max(0, lifetime - 1);
if (!lifetime) instance_destroy();
