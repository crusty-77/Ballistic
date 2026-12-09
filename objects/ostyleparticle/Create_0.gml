points = "100"
style = "LONGSHOT"
color = c_aqua
newcolor = 1
image_angle = random_range(-8, 8)

repeat 5 { instance_create_layer(x, y, layer, osparkle) }

y -= 45
playsound(soundstyle)
bright_set(2)