if position_meeting(mouse_x, mouse_y, self) {
	
	button()
	if !place_meeting(x, y, ocharacterselect_border) {
		image_xscale = 1.1
		image_yscale = 1.1
		}
	else {
		image_xscale = 1
		image_yscale = 1
		audio_stop_sound(soundclick)
		}
	if mouse_check_button_pressed(mb_left) {
		ocharacterselect_border.x = x
		ocharacterselect_border.y = y
		
		global.character = "frickface"
		ocharacterselectmusic.alarm[0] = 1
		
		ocharacterpreviewthing.sprite_index = sfrickface_idle
		ocharacterpreviewthing.highscore = global.score_frickface
		
		odescriptionsquare.title = "FRICKFACE"
		odescriptionsquare.description =
		"ABILITY- Every ball onscreen spawns an explosion, which destroys nearby pegs. (10 second cooldown)"
		playsound(sound_frickface)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}