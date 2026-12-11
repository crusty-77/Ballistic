ballcreate()
grav = 0.45
spd = 25
launch_angle = point_direction(x, y, mouse_x, mouse_y) //finds out what direction to launch the ball
	
	launched = true
	xspd = lengthdir_x(spd, launch_angle)
	yspd = lengthdir_y(spd, launch_angle)
	
ballstogive = 0
pegsgot = 0