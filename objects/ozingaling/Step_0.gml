if shooting { image_angle = point_direction(x, y, mouse_x, mouse_y) }
 else { image_angle = 0 }
 
if keyboard_check_pressed(vk_space) and abilitycan and !ogame.gameover {
	
	if ballmode = true {
abilitycan = false
alarm[1] = abilitycooldown
ballmode = false
instance_destroy(oball_zingaling)
ogame.alarm[0] = 5
if !position_meeting(x, y, oball) { ogame.canspawnball = true }
	}

else {
ballmode = true
instance_create_layer(x, y, layer, oball_zingaling)
with oball { if !launched { instance_destroy() } }
	}
	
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
	
	if ballmode { image_alpha = 0 }
	else { image_alpha = 1 }