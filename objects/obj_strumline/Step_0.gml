///@description 
	for(var i = 0; i < array_length(global.notes); i++)
	{
		if(global.downscroll ? note_get_y(i) > 0 : note_get_y(i) < room_height)
		{
			var obj = instance_create_depth(x + (spacing * global.notes[i].note_type), y + 0.275 * (size/4), 0, obj_note);
			obj.index = i;
			obj.image_index = global.notes[i].note_type;
			
			global.notes[i].note_spawn = true;
		}
		
		with(global.notes[i])
		{
			if(note_type == NOTE.LEFT && note_spawn && keyboard_check_pressed(vk_left))
			{}	// TODO: add hit windows
		}
	}