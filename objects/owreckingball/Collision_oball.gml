var awaydirection = point_direction(x, y, other.x, other.y)
other.spd *= 1.1

other.xspd = lengthdir_x(other.spd, awaydirection) + xspd
other.yspd = lengthdir_y(other.spd, awaydirection) + yspd