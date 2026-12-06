points = 0

ballcooldown = 120
balls = 1
maxballs = 3
canspawnball = true

time = 20

alarm[0] = ballcooldown
alarm[1] = 60

function spawnpegs() {
repeat 20 {
	instance_create_layer(x, y, layer, opeg)
}
}

spawnpegs()