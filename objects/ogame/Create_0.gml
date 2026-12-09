points = 0
scoreadd = 100
pegpitch = 0.9
totalscore = 0

ballcooldown = 100
balls = 1
maxballs = 3
canspawnball = true

time = 18
timer = true
timeadd = 20
pegamount = 20

massacrecounter = 0

alarm[0] = ballcooldown
alarm[1] = 60
alarm[4] = 1

function spawnpegs() {
repeat pegamount {
	instance_create_layer(x, y, layer, opeg)
	}
	pegamount++
	instance_create_layer(x, y, layer, bgscroll)
	instance_create_layer(x, y, layer, opeg_bomb)
}

spawnpegs()

cursor_sprite = scursor
window_set_cursor(cr_none)

audio_stop_all()
playmusic(music_game, 0, 84.32)