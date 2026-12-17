
randomize();
fovy();
settings_init();
translation_init();
vela();
process_init();
weapon_data();
input_mapping();

G Manifest;
Manifest = {
	name: "Farm of Doom",
	version: "1.0",
	build: "indev",
	author: "Twisted Cerberus",
}

G Debug;
Debug = {
	velaUI: false,
}

G Paused;
Paused = false;

G KeyboardBusy;
KeyboardBusy = false;

// Audiogroups
audio_group_load(audiogroup_sfx);

cursor_sprite = sCursor_1;
draw_set_font(fnt_main);
