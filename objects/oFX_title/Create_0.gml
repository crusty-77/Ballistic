screenshake = 20
yellow = 1
brightness = 1
damage = 0

shakeremove = 1
shakemax = 15

yellowremove = 0.05
yellowmax = 0.5

brightnessremove = 0.01
brightnessmax = 1.15

vigcolor = syellow

shakelayer = layer_get_fx("Effect_screenshake");
shakeparams = fx_get_parameters(shakelayer);

alarm[0] = 1