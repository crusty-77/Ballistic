image_xscale = 0.1
image_yscale = 0.1
growth = 0.15
parent = 0

scoreadd = 100
scoregrowth = 10

pegref = 0
function whenkillpeg() {
	alarm[0] = 1
}

playsoundrandom(soundexplosion)
screenshakeadd(7)
bright_add(0.04)
vig_add(0.2)