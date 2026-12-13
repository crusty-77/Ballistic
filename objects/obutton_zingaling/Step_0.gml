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
		
		global.character = "zingaling"
		ocharacterselectmusic.alarm[0] = 1
		
		ocharacterpreviewthing.sprite_index = szingaling_idle
		ocharacterpreviewthing.highscore = global.score_zingaling
		
		odescriptionsquare.title = "ZINGALING"
		odescriptionsquare.description =
		"ABILITY- Zingaling becomes a ball and jumps toward your cursor. When the ball is cancelled, gives you ammo back based on how many pegs the ball hit. Has a 1 in 2 chance to spawn a ball when hitting a peg. (7 sec. cooldown)"
		playsound(sound_zingaling)
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}