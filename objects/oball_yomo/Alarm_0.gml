if gravenabled = false and shattershard {
	repeat 2 {
		var ball = instance_create_layer(x, y, layer, oball_yomo)
		ball.launched = true
		ball.xspd = random_range(-7, 7)*xspd/7
		ball.yspd = random_range(-3, -6)*-yspd/4.5
		ball.gravenabled = true
		ball.sprite_index = sball_yomo
		ball.image_alpha = 1
		sprite_index = sball_yomo
	}
}
ballalarm0()