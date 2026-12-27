///@description 
	if(audio_sound_get_track_position(obj_level.song) - 1 == global.notes[| 0].note_pos)
	{
		var obj = instance_create_depth(x + (64 * global.notes[| 0].note_type), 200, 0, obj_note);
		obj.type = global.notes[| 0].note_type;
	}