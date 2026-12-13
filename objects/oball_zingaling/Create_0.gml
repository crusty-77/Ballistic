ballcreate()
grav = 0.45
spd = 25
launch_angle = point_direction(x, y, mouse_x, mouse_y) //finds out what direction to launch the ball
	
	launched = true
	xspd = lengthdir_x(spd, launch_angle)
	yspd = lengthdir_y(spd, launch_angle)
	
ballstogive = 0
pegsgot = 0
image_alpha = 1

function whenkillpeg() {
	sprite_index = szingaling_ball_hit
	hitstop = true
	var awaydirection = point_direction(pegref.x, pegref.y, x, y)
spd *= 0.95

xspd = lengthdir_x(spd, awaydirection)
yspd = lengthdir_y(spd, awaydirection)

if distance_to_point(lastpeghit_x, lastpeghit_y) >= 850 and gravenabled
{ initstyle_longshot = true }

alarm[0] = 5

timesincelasthit = 0

lastpeghit_x = x
lastpeghit_y = y

combo = true
comboamount++
alarm[2] = 25
}