
var bg = layer_get_id("Background");
var bg1 = layer_get_id("Background_1");

layer_y(bg, sin(current_time/200) * 5);
layer_y(bg1, (sin(current_time/150) * 4) + 64);
