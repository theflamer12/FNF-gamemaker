///@description 
	cursor_pos += keyboard_check_pressed(ord("A")) - keyboard_check_pressed(ord("Z"));
	
	if(keyboard_check_pressed(vk_right))
		note_create(NOTE.RIGHT, cursor_pos);
	
	if(keyboard_check_pressed(vk_left))
		note_create(NOTE.LEFT, cursor_pos);

	if(keyboard_check_pressed(vk_up))
		note_create(NOTE.UP, cursor_pos);
	
	if(keyboard_check_pressed(vk_down))
		note_create(NOTE.DOWN, cursor_pos);
	
	if(keyboard_check_pressed(vk_escape))
	{
		var dialog = get_save_filename("", ""), file;
		
		if(dialog == "")
			exit;
		
		file = file_text_open_write(dialog + JSON_EXTENSION);
		file_text_write_string(file, json_stringify({ notes : global.notes }, true));
		file_text_close(file);
	}