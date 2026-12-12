if position_meeting(mouse_x, mouse_y, self) {
	
	button()
	if mouse_check_button_pressed(mb_left) {
		ocharacterselect_border.x = x
		ocharacterselect_border.y = y
		
		global.character = "carl"
		ocharacterselectmusic.alarm[0] = 1
		ocharacterpreviewthing.sprite_index = scarl_idle
		
		odescriptionsquare.title = "CARL"
		odescriptionsquare.description =
		"ABILITY- Spawns a wrecking ball at your cursor that lasts 4 seconds. The wrecking ball swings and destroys pegs it touches. (20 second cooldown)"
		playsound(sound_carl)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}