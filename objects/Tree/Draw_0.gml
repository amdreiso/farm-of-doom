draw_sprite_ext(sPlayer_Shadow, 0, x, y, 1, 1, 0, c_white, 1);
image_angle = angle;

gpu_set_fog(fog_time, c_white, 0, 1);
draw_self();
gpu_set_fog(false, c_white, 0, 1);
