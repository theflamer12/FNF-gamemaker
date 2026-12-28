///@description 
	for(var i = 0; i < ds_list_size(global.notes); i++)
	{
		with(global.notes[| i])
		{
			draw_sprite(spr_charter_arrows, note_type, 64 * note_type, 0.064 * note_pos - 64 * other.cursor_pos);
		}
	}