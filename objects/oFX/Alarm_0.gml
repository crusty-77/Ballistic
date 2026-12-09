//Screenshake

if screenshake > 0 {
	
	screenshake -= shakeremove
	
} else { screenshake = 0 }

if screenshake > shakemax { screenshake = shakemax }


shakeparams.g_Magnitude = screenshake

fx_set_parameters(shakelayer, shakeparams);

///////////////////////////////

//Yellow edge thing

if yellow < 1 { yellow += yellowremove }
else { yellow = 1 }

if yellow < yellowmax { yellow = yellowmax }


yellowparams.g_VignetteEdges = [yellow, 2]
yellowparams.g_VignetteTexture = vigcolor

fx_set_parameters(yellowlayer, yellowparams);

///////////////////////////////

//background flash

if brightness > 1 { brightness -= brightnessremove }
else { brightness = 1 }

if brightness > brightnessmax { brightness = brightnessmax }


brightparams.g_ContrastBrightness = brightness

fx_set_parameters(brightlayer, brightparams);

alarm[0] = 2