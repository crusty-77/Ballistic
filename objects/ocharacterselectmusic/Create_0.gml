audio_stop_all()

song1 = audio_play_sound(charselectbasic, 0, true)
	audio_sound_loop(song1, true)
	audio_sound_loop_start(song1, 1.35)
	///////////////////////////////////
song2 = audio_play_sound(charselectfrickface, 0, true)
	audio_sound_loop(song2, true)
	//////////////////////////////
song3 = audio_play_sound(charselectyomo, 0, true)
	audio_sound_loop(song3, true)
	//////////////////////////////
song4 = audio_play_sound(charselectcarl, 0, true)
	audio_sound_loop(song4, true)
	//////////////////////////////
song5 = audio_play_sound(charselectzingaling, 0, true)
	audio_sound_loop(song5, true)
	//////////////////////////////
	audio_sound_gain(song2, 0)
	audio_sound_gain(song3, 0)
	audio_sound_gain(song4, 0)
	audio_sound_gain(song5, 0)