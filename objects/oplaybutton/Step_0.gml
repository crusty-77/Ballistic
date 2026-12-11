if place_meeting(x, y, ocursor) {
	if image_xscale = 1 { playsound(soundclick) }
	image_xscale = 1.1
	image_yscale = 1.1
} else {
	image_xscale = 1
	image_yscale = 1
	}

if mouse_check_button_pressed(mb_left) and place_meeting(x, y, ocursor) {
	room = Room_characterselect
	}
	
	if keyboard_check_pressed(vk_escape) { game_end() }