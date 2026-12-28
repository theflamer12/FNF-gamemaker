///@description 
	for(var i = 0; i < ds_list_size(global.notes); i++)
	{
		if(global.downscroll ? note_get_y(i) > 0 : note_get_y(i) < room_height)
		{
			var obj = instance_create_depth(x + (64 * global.notes[| i].note_type), y + 0.275 * 104, 0, obj_note);
			obj.index = i;
		}
	}