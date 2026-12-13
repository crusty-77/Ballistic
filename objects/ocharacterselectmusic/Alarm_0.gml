audio_sound_gain(song1, 0, 500)
switch global.character {
	
	case "frickface":
	audio_sound_gain(song2, 1, 500)
	audio_sound_gain(song3, 0, 500)
	audio_sound_gain(song4, 0, 500)
	audio_sound_gain(song5, 0, 500)
	break;
	
	case "yomo":
	audio_sound_gain(song2, 0, 500)
	audio_sound_gain(song3, 1, 500)
	audio_sound_gain(song4, 0, 500)
	audio_sound_gain(song5, 0, 500)
	//playsound(sound_yomo)
	break;
	
	case "carl":
	audio_sound_gain(song2, 0, 500)
	audio_sound_gain(song3, 0, 500)
	audio_sound_gain(song4, 1, 500)
	audio_sound_gain(song5, 0, 500)
	//playsound(sound_carl)
	break;
	
	case "zingaling":
	audio_sound_gain(song2, 0, 500)
	audio_sound_gain(song3, 0, 500)
	audio_sound_gain(song4, 0, 500)
	audio_sound_gain(song5, 1, 500)
	//playsound(sound_zingaling)
	break;
	
}

playsound(soundpoint)