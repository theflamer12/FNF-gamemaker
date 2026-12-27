///@description 
	timer = min(timer + 1 / 30, 1);
	
	y = 200 * ease_out_expo(timer)// + ystart * ease_out_expo(1 - timer);