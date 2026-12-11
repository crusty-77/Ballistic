if position_meeting(mouse_x, mouse_y, self) {
	
	button()
	if mouse_check_button_pressed(mb_left) {
		ocharacterselect_border.x = x
		ocharacterselect_border.y = y
		
		global.character = "frickface"
		ocharacterselectmusic.alarm[0] = 1
		
		ocharacterpreviewthing.sprite_index = sfrickface_idle
		
		odescriptionsquare.title = "FRICKFACE"
		odescriptionsquare.description =
		"ABILITY- Every ball onscreen spawns an explosion, which destroys nearby pegs. (10 second cooldown)"
		playsound(sound_frickface)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}