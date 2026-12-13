ballalarm0()
var chance = irandom_range(1, 3)
if chance = 1 {
	var ball = instance_create_layer(x, y, layer, oball_urchin)
		ball.launched = true
		ball.xspd = random_range(-7, 7)*xspd/7
		ball.yspd = random_range(-3, -6)*-yspd/4.5
		ball.gravenabled = true
		ball.image_alpha = 1
	}
pegsgot++
if pegsgot = 2 or pegsgot = 4 or pegsgot = 6 { ballstogive++ }
sprite_index = szingaling_ball