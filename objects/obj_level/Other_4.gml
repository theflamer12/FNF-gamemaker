///@description 
	// Clear all of the notes
	//note_clear_all();
	
	// Play the song
	song = audio_play_sound(inst_dadbattle, 0, false);			// Instrumental
	player_voc = audio_play_sound(vocp_dadbattle, 0, false);	// Player voice
	opp_voc = audio_play_sound(voco_dadbattle, 0, false);		// Opponent voice
		
	/*/ Open the song file
	ini_open(song_filename + INI_EXTENSION);
	
	// Get its information
	global.bpm = ini_read_real(INI_SECTION_SONG, INI_KEYS_SONG[0], 180);
	ds_list_read(global.notes, ini_read_string(INI_SECTION_SONG, INI_KEYS_SONG[1], noone));
	
	// Close the file
	ini_close();