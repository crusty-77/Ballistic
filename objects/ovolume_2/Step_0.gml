if place_meeting(x, y, ocursor) {
	if image_xscale = 1 { playsound(soundclick) }
	image_xscale = 1.1
	image_yscale = 1.1
} else {
	image_xscale = 1
	image_yscale = 1
	}

if mouse_check_button_pressed(mb_left) and place_meeting(x, y, ocursor) and audio_get_master_gain(0) < 3 {
	audio_master_gain(audio_get_master_gain(0)+0.1)
	}