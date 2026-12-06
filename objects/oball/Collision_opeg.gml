var awaydirection = point_direction(other.x, other.y, x, y)
spd *= 0.95

xspd = lengthdir_x(spd, awaydirection)
yspd = lengthdir_y(spd, awaydirection)

gravenabled = true

if alarm[0] = -1 {
	pegpitch += 0.07
	alarm[0] = 6
	playsound(soundbreak)
	ogame.points += scoreadd
	scoreadd += scoregrowth
	}
pegtodelete = other
other.sprite_index = speg_gone
hitstop = true

//zippah was begging me to code this system with claude, had to block him for about 2 days
//this is a joke
