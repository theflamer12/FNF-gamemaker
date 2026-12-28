global.notes = ds_list_create();

enum NOTE
{
	LEFT,
	DOWN,
	UP,
	RIGHT,
	ALL
}

function song_get_position()
{
	return audio_sound_get_track_position(obj_level.song) * 1000;
}

function note_get_y(index)
{
	// 0.45 is a pixel per milli-seconds
	return 0.45 * (song_get_position() - global.notes[| index].note_pos) * obj_level.scroll_speed * (global.downscroll ? 1 : -1);
}

function note_create(type, pos, event = noone)
{
	if(note_check_pos(type, pos))
		exit;
	
	ds_list_add(global.notes,
	{
		note_type : type,
		note_pos : pos * 1000,
		note_event : event,
	});
}

/// @description			Checks if a note is at the given position
function note_check_pos(type, pos)
{
	for(var i = 0; i < ds_list_size(global.notes); i++)
		with(global.notes[| i])
			if(note_pos == pos && note_type == type)
				return true;
	
	return false;
}

function note_clear_all()
{
	ds_list_clear(global.notes);
}