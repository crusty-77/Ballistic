switch global.character {
	
	case "yomo":
	instance_create_layer(x, y, layer, oyomo)
	instance_destroy()
	break
	
	case "carl":
	instance_create_layer(x, y, layer, ocarl)
	instance_destroy()
	break
	
	case "frickface":
	instance_create_layer(x, y, layer, ofrickface)
	instance_destroy()
	break
	
}

shooting = false
shootsprite = szingaling_shoot
idlesprite = szingaling_idle
chargesprite = szingaling_charge

abilitycan = true
abilitycooldown = 420

shake = false
shakeamount = 0
ogxoffset = 64
ogyoffset = 64

ballmode = false