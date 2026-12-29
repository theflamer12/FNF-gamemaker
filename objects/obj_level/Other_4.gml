///@description 
	var file, json = "";
	
	// Clear all of the notes
	note_clear_all();
	
	// Play the song
	song = audio_play_sound(inst_dadbattle, 0, false);			// Instrumental
	player_voc = audio_play_sound(vocp_dadbattle, 0, false);	// Player voice
	opp_voc = audio_play_sound(voco_dadbattle, 0, false);		// Opponent voice
		
	// Open the song file
	file = file_text_open_read(song_filename + JSON_EXTENSION);
	
	// Read the entire file
	while(!file_text_eof(file))
		json += file_text_readln(file);
	
	// Parse the string
	json = json_parse(json);
	
	// Get its information
	global.notes = json.notes;
	
	// Close the file
	file_text_close(file);