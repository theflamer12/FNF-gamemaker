///@description 
	y = ystart + note_get_y(index); // + OFFSET
	
	if(global.downscroll ? y > room_height : y < 0)
		instance_destroy();