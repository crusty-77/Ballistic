instance_destroy()
var splode = instance_create_layer(x, y, layer, oexplosion)
splode.parent = instance_nearest(x, y, oball)
ogame.alarm[3] = 1