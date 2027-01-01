global.notes = [];

enum NOTE
{
	LEFT,
	DOWN,
	UP,
	RIGHT,
	ALL
}

/// @description			Returns the song's position in milli-seconds
function song_get_position()
{
	return audio_sound_get_track_position(obj_level.song) * 1000;
}

function note_get_y(index)
{
	// 0.45 is a pixel per milli-seconds
	return 0.45 * (song_get_position() - global.notes[index].note_pos) * obj_level.scroll_speed * (global.downscroll ? 1 : -1);
}

function note_get_x(direction)
{
	switch(direction)
	{
		case NOTE.LEFT:
			return 0;
		
		default:
			return 0;
	}
}

function note_create(type, pos, event = noone)
{
	if(note_check_pos(type, pos))
		exit;
	
	array_push(global.notes,
	{
		note_type : type,
		note_pos : pos,
		note_event : event,
		note_spawn : false,
	});
}

/// @description			Checks if a note is at the given position
function note_check_pos(type, pos)
{
	for(var i = 0; i < array_length(global.notes); i++)
		with(global.notes[i])
			if(note_pos == pos && note_type == type)
				return true;
	
	return false;
}

function note_clear_all()
{
	global.notes = [];
}