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
		room_goto(rm_template);
	/*{
		var dialog = get_save_filename("", "");
		
		if(dialog == "")
			exit;
		
		ini_open(dialog + INI_EXTENSION);
		ini_write_real(INI_SECTION_SONG, INI_KEYS_SONG[0], bpm);
		ini_write_string(INI_SECTION_SONG, INI_KEYS_SONG[1], ds_list_write(global.notes));
		ini_close();
	}