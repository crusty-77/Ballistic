if timer {
time--
if time <= 10 {
	playsound(soundtimer)
	}
if time = 5 { playsound(soundcountdown) }
if time <= 5 {
	musicpitch += 0.03
	audio_sound_pitch(music, musicpitch)
}
if time < 0 {
	
	time = 0
	canspawnball = false
	instance_destroy(opeg)
	instance_destroy(okillspegs)
	audio_stop_all()
	alarm[0] = -1
	alarm[1] = -1
	alarm[2] = -1
	alarm[3] = -1
	alarm[4] = -1
	gameover = true
	playmusic(musicgameover, 2, 9999)
	instance_create_layer(x, y, layer, ogameover)
	
	if global.character = "frickface" and totalscore > global.score_frickface { global.score_frickface = totalscore }
	if global.character = "yomo" and totalscore > global.score_yomo { global.score_yomo = totalscore }
	if global.character = "carl" and totalscore > global.score_carl { global.score_carl = totalscore }
	if global.character = "zingaling" and totalscore > global.score_zingaling { global.score_zingaling = totalscore }
	save()
	
	}
if !gameover { alarm[1] = 60 }
}