xspd = 0 //x speed
yspd = 0 //y speed

grav = 0.3 //gravity strength
gravenabled = false //if this is true, the ball is affected by gravity

launch_angle = point_direction(x, y, mouse_x, mouse_y) //what direction the ball is sent upon launch

spd = 12
startingspd = spd //how fast the ball is sent upon launch
maxspd = 40
launched = false //if this is set to false, we can left click to launch the ball

hitstop = false
pegtodelete = 0

pegpitch = 0.9
scoreadd = 100
scoregrowth = 10