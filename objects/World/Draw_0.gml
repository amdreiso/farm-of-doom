
if (instance_exists(Region_Build)) {
	var r = Region_Build;
	
	draw_sprite_ext(sAreaDelimiter, 0, r.bbox_left,  r.bbox_top, 1, 1, 0, c_white, 1);
	draw_sprite_ext(sAreaDelimiter, 0, r.bbox_right, r.bbox_top, 1, 1, 0, c_white, 1);
	draw_sprite_ext(sAreaDelimiter, 0, r.bbox_left,  r.bbox_bottom, 1, 1, 0, c_white, 1);
	draw_sprite_ext(sAreaDelimiter, 0, r.bbox_right, r.bbox_bottom, 1, 1, 0, c_white, 1);

	with (Region_Build) {
		var width = ds_grid_width(map);
		var height = ds_grid_height(map);
		
		for (var i = 0; i < width; i++)
		for (var j = 0; j < height; j++) {
			var cell = map[# i, j];
			if (!cell) continue;
			
			var index = 0;
			if (map[# i-1, j-1] && map[# i, j-1] && map[# i+1, j-1] &&
				map[# i-1, j]   &&                  map[# i+1, j]   &&
				map[# i-1, j+1] && map[# i, j+1] && map[# i+1, j+1]) {
					
				index = 15;
			}
			else if (map[# i-1, j-1] && map[# i, j-1] &&
					 map[# i-1, j]   && map[# i+1, j] &&
					 map[# i, j+1]   && map[# i+1, j+1]) {
					
				index = 15;
			}
			else if (map[# i, j-1]   && map[# i+1, j-1] &&
					 map[# i-1, j]   && map[# i+1, j]   &&
					 map[# i-1, j+1] && map[# i, j+1]) {
					
				index = 15;
			}
			else if (map[# i, j-1] && map[# i, j+1] &&
					 map[# i-1, j] && map[# i+1, j]) {
					
				index = 15;
			}
			else if (map[# i, j-1] && map[# i, j+1] && map[# i-1, j]) {
				index = 14;
			}
			else if (map[# i, j-1] && map[# i, j+1] && map[# i+1, j]) {
				index = 13;
			}
			else if (map[# i-1, j] && map[# i, j+1] && map[# i+1, j]) {
				index = 12;
			}
			else if (map[# i-1, j] && map[# i, j-1] && map[# i+1, j]) {
				index = 11;
			}
			else if (map[# i, j-1] && map[# i, j+1]) {
				index = 10;
			}
			else if (map[# i-1, j] && map[# i+1, j]) {
				index = 9;
			}
			else if (map[# i-1, j] && map[# i, j-1]) {
				index = 8;
			}
			else if (map[# i+1, j] && map[# i, j-1]) {
				index = 7;
			}
			else if (map[# i+1, j] && map[# i, j+1]) {
				index = 6;
			}
			else if (map[# i-1, j] && map[# i, j+1]) {
				index = 5;
			}
			else if (map[# i, j+1]) {
				index = 4;
			}
			else if (map[# i, j-1]) {
				index = 3;
			}
			else if (map[# i-1, j]) {
				index = 2;
			}
			else if (map[# i+1, j]) {
				index = 1;
			}
			else {
				index = 0;
			}
			
			draw_sprite_ext(cell, index, x + i * 8, y + j * 8, 1, 1, 0, c_white, 1);
			
		}
	}
}
