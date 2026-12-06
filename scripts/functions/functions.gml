function playsound(sound) { //makes sounds easier
	
	audio_play_sound(sound, 0, false)
	
}


function playandendsound(sound) { //end all instances of the sound you want to play, then play the sound
	
	audio_stop_sound(sound)
	audio_play_sound(sound, 0, false)
	
}

function playsoundrandom(sound) {
	
	audio_play_sound(sound, 0, false)
	audio_sound_pitch(sound, random_range(0.8, 1.2) )
	
}

function playandendsoundrandom(sound) {
	
	audio_stop_sound(sound)
	audio_play_sound(sound, 0, false)
	audio_sound_pitch(sound, random_range(0.8, 1.2) )
	
}


function playmusic(music, start, stop) { //play a music at the music volume
	
	var song = audio_play_sound(music, 0, true)
	audio_sound_loop_start(song, start)
	audio_sound_loop_end(song, stop)
	
	audio_sound_loop(song, true)
	
}

///////////////////////////////////////////////

function randompegposition() {
	
	x = random_range(50, 1450)
	y = random_range(280, 900)
	
}