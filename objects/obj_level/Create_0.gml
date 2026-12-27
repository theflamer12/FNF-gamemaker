///@description 
	song_filename = "";
	
	// Get the notes
	var file = ini_open(song_filename + INI_EXTENSION);
	ds_list_read(global.notes, ini_read_string(INI_SECTION_SONG, INI_KEYS_SONG[1], noone));
	ini_close();