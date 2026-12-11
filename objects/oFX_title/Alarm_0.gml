//Screenshake

if screenshake > 0 {
	
	screenshake -= shakeremove
	
} else { screenshake = 0 }

if screenshake > shakemax { screenshake = shakemax }


shakeparams.g_Magnitude = screenshake

fx_set_parameters(shakelayer, shakeparams);

alarm[0] = 2