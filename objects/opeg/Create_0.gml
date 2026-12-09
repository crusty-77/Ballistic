image_angle = random_range (1, 360)
randomsprite = irandom_range(1, 2)
if randomsprite = 1 { sprite_index = speg_1 }
if randomsprite = 2 { sprite_index = speg_2 }

rarechance = irandom_range(1, 100)
if rarechance = 100 { sprite_index = speg_gubby }

randompegposition()

move = true
yspd = 33
while place_meeting(x, y, opeg) { randompegposition() }