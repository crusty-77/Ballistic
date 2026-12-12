stringthing = "Hold/click m1 to charge, and release to fire!"

points = 0
scoreadd = 100
pegpitch = 0.9
totalscore = 0

ballcooldown = 100
balls = 1
maxballs = 3
canspawnball = true

ballsprite = sbomb_UI
switch global.character {
	case "yomo":
	ballsprite = scrystal_UI
	break
	
	case "zingaling":
	ballsprite = surchin_UI
	break
	
	case "carl":
	ballsprite = sbrick_UI
	break
}

abilitysprite = sabilityrender_frickface
switch global.character {
	case "yomo":
	abilitysprite = sabilityrender_yomo
	break
	
	case "zingaling":
	abilitysprite = sabilityrender_zingaling
	break
	
	case "carl":
	abilitysprite = sabilityrender_carl
	break
}

time = 20
fulltime = time
timer = true
timeadd = 20
pegamount = 20

stage = 0

massacrecounter = 0

gameover = false

alarm[0] = ballcooldown
alarm[1] = 60
alarm[4] = 1

function spawnpegs() {
repeat pegamount {
	instance_create_layer(x, y, layer, opeg)
	}
	pegamount++
	stage++
	if stage mod 3 = 0 { fulltime-- }
	instance_create_layer(x, y, layer, bgscroll)
	instance_create_layer(x, y, layer, opeg_bomb)
}

spawnpegs()


audio_stop_all()
music = audio_play_sound(music_game, 0, true)
audio_sound_loop_start(music, 0)
audio_sound_loop_end(music, 84.32)
audio_sound_loop(music, true)

musicpitch = 1