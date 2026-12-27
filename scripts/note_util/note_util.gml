global.notes = ds_list_create();

enum NOTE
{
	LEFT,
	DOWN,
	UP,
	RIGHT,
	ALL
}

function note_create(type, pos, event = noone)
{
	if(note_check_pos(type, pos))
		exit;
	
	ds_list_add(global.notes,
	{
		note_type : type,
		note_pos : pos,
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