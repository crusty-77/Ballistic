if position_meeting(mouse_x, mouse_y, self) {
	
	button()
	if mouse_check_button_pressed(mb_left) {
		ocharacterselect_border.x = x
		ocharacterselect_border.y = y
		
		global.character = "yomo"
		ocharacterselectmusic.alarm[0] = 1
		
		ocharacterpreviewthing.sprite_index = syomo_idle
		
		odescriptionsquare.title = "YOMO"
		odescriptionsquare.description =
		"ABILITY- For a 2.5 second duration, all balls thrown become Shattershards, which burst into 3 balls when hitting a peg. Resets your ammo to 1 on use. (12 second cooldown)"
		playsound(sound_yomo)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}