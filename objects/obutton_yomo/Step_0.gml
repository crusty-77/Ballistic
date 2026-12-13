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
		
		global.character = "yomo"
		ocharacterselectmusic.alarm[0] = 1
		
		ocharacterpreviewthing.sprite_index = syomo_idle
		ocharacterpreviewthing.highscore = global.score_yomo
		
		odescriptionsquare.title = "YOMO"
		odescriptionsquare.description =
		"ABILITY- For a 2.5 second duration, all balls thrown become Shattershards, which burst into 3 balls when hitting a peg. Resets your ammo to 1 on use. (17 second cooldown)"
		playsound(sound_yomo)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}