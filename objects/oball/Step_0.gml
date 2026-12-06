if !hitstop { //if hitstop = true the ball litterally does nothing
	
if mouse_check_button(mb_left) and launched = false and spd < maxspd { spd += 0.5 }

if mouse_check_button_released(mb_left) and launched = false { //launch the ball when you left click
	
	launch_angle = point_direction(x, y, mouse_x, mouse_y) //finds out what direction to launch the ball
	
	launched = true
	xspd = lengthdir_x(spd, launch_angle)
	yspd = lengthdir_y(spd, launch_angle)
	
	ogame.canspawnball = true
	ogame.balls--
	
	odemolitionist.shooting = true
	odemolitionist.sprite_index = odemolitionist.shootsprite
	odemolitionist.alarm[0] = 10
	
}

else if launched = true {

x += xspd
y += yspd
image_angle -= xspd*0.2

if gravenabled { yspd += grav }

}

if keyboard_check_pressed(ord("R")) {
	
	room_restart()
	
}

}