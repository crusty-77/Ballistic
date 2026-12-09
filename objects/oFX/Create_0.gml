screenshake = 0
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

yellowlayer = layer_get_fx("Effect_yellowedges");
yellowparams = fx_get_parameters(yellowlayer);

brightlayer = layer_get_fx("Effect_brightness");
brightparams = fx_get_parameters(brightlayer);

alarm[0] = 1