if shooting { image_angle = point_direction(x, y, mouse_x, mouse_y) }
 else { image_angle = 0 }
 
if keyboard_check_pressed(vk_space) and abilitycan and !ogame.gameover {
abilitycan = false
alarm[1] = abilitycooldown
shattershard = true
alarm[2] = 150
instance_create_layer(x, y, layer, ocrystalUI)
with oball { if oyomo.shattershard = true and launched = false
	{ sprite_index = sshattershard shattershard = true }
	}
ogame.balls = 1
}

if sprite_index != idlesprite {
	if mouse_x > x { image_yscale = 1 }
	else { image_yscale = -1 }
} else { image_yscale = 1 }

if sprite_index = chargesprite {
	shake = true
	shakeamount += 0.1
} else {
	shakeamount = 0
	shake = false
}

if shake {
	sprite_set_offset(chargesprite,
	ogxoffset+random_range(-shakeamount, shakeamount),
	ogyoffset+random_range(-shakeamount, shakeamount) )
}

//shattershard = false