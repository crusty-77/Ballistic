function playsound(sound) { //makes sounds easier
	
	audio_play_sound(sound, 0, false)
	
}


function playandendsound(sound) { //end all instances of the sound you want to play, then play the sound
	
	audio_stop_sound(sound)
	audio_play_sound(sound, 0, false)
	
}

function playsoundrandom(sound) {
	
	audio_play_sound(sound, 0, false)
	audio_sound_pitch(sound, random_range(0.8, 1.2) )
	
}

function playandendsoundrandom(sound) {
	
	audio_stop_sound(sound)
	audio_play_sound(sound, 0, false)
	audio_sound_pitch(sound, random_range(0.8, 1.2) )
	
}


function playmusic(music, start, stop) { //play a music at the music volume
	
	var song = audio_play_sound(music, 0, true)
	audio_sound_loop_start(song, start)
	audio_sound_loop_end(song, stop)
	
	audio_sound_loop(song, true)
	
}

///////////////////////////////////////////////

function randompegposition() {
	
	x = random_range(50, 1450)
	y = random_range(-800, -180)
	
}

function whenpeghit() {
if move = false {
	
alarm[0] = 5
sprite_index = speg_gone
playsound(soundbreak)

other.pegref = self
other.whenkillpeg()

screenshakeadd(4)
vig_add(0.1)
bright_add(0.025)

ogame.massacrecounter++

if ogame.massacrecounter >= 6 {
var scoreparticle = instance_create_layer(x, y, layer, ostyleparticle)
	scoreparticle.points = 300
	scoreparticle.style = "MASSACRE"
	ogame.totalscore += 300
	ogame.massacrecounter = 0
	}
	
if ogame.time <= 0 and instance_number(opeg) = 1 {
	var scoreparticle = instance_create_layer(x, y, layer, ostyleparticle)
	scoreparticle.points = 150
	scoreparticle.style = "CLUTCH"
		}
	}
}

function pegcreate() {
randompegposition()

move = true
yspd = 33
while place_meeting(x, y, opeg) { randompegposition() }
}

////////////////////////////////////////////////

function screenshakeadd(amount) {
	
	oFX.screenshake += amount
	
}

function screenshakeset(amount) {
	
	oFX.screenshake = amount
	
}



function vig_add(amount) {
	
	oFX.yellow -= amount
	
}

function vig_set(amount) {
	
	oFX.yellow = amount
	
}

function bright_add(amount) {
	
	oFX.brightness += amount
	
}

function bright_set(amount) {
	
	oFX.brightness = amount
	
}

//////////////////////////////////////////

function ballstep() {
	if mouse_check_button(mb_left) and launched = false and spd < maxspd {
		spd += 0.5
		launchpitch += 0.01
		audio_sound_pitch(chargesound, launchpitch)
		}
	if mouse_check_button(mb_left) and launched = false and !audio_is_playing(soundcharge) {
		chargesound = audio_play_sound(soundcharge, 0, true)
		audio_sound_pitch(chargesound, launchpitch)
	}

if mouse_check_button_released(mb_left) and launched = false { //launch the ball when you left click
	
	launch_angle = point_direction(x, y, mouse_x, mouse_y) //finds out what direction to launch the ball
	
	launched = true
	xspd = lengthdir_x(spd, launch_angle)
	yspd = lengthdir_y(spd, launch_angle)
	
	ogame.canspawnball = true
	ogame.balls--
	
	ozingaling.shooting = true
	ozingaling.sprite_index = ozingaling.shootsprite
	ozingaling.alarm[0] = 10
	
	image_alpha = 1
	
	audio_stop_sound(soundcharge)
	playsound(soundthrow)
	
	ogame.stringthing = "You can have multiple balls onscreen, but your shots use ammo."
	
}

else if launched = true {

x += xspd
y += yspd
image_angle -= xspd*0.2
if abs(xspd) + abs(yspd) >= 35 { trail(0.1) }

if gravenabled { yspd += grav }

}

if y > room_height { instance_destroy() }

timesincelasthit++
}

//////////////////////////////////////

function ballalarm0() {
	gravenabled = true
	hitstop = false
var scoreparticle = instance_create_layer(x, y, layer, oscoreparticle)
scoreparticle.points = scoreadd
ogame.totalscore += scoreadd
scoreadd += scoregrowth

if initstyle_longshot {
	var scoreparticle = instance_create_layer(x, y, layer, ostyleparticle)
	scoreparticle.points = 150
	scoreparticle.style = "LONGSHOT"
	ogame.totalscore += 150
	initstyle_longshot = false
}

if comboamount = 3 {
	var scoreparticle = instance_create_layer(x, y, layer, ostyleparticle)
	scoreparticle.points = 150
	scoreparticle.style = "COMBO"
	ogame.totalscore += 150
	combo = false
	comboamount = 0
}
}

///////////////////////////////////

function ballcreate() {
	image_alpha = 0
	xspd = 0 //x speed
yspd = 0 //y speed

grav = 0.3 //gravity strength
gravenabled = false //if this is true, the ball is affected by gravity

launch_angle = point_direction(x, y, mouse_x, mouse_y) //what direction the ball is sent upon launch

spd = 12
startingspd = spd //how fast the ball is sent upon launch
maxspd = 40
launched = false //if this is set to false, we can left click to launch the ball

hitstop = false
pegref = 0

pegpitch = 0.9
scoreadd = 100
scoregrowth = 10

chargesound = 0
launchpitch = 1

timesincelasthit = 0
lastpeghit_x = 0
lastpeghit_y = 0

combo = false
comboamount = 0

initstyle_longshot = false
initstyle_fastball = false

function whenkillpeg() {
	hitstop = true
	var awaydirection = point_direction(pegref.x, pegref.y, x, y)
spd *= 0.95

xspd = lengthdir_x(spd, awaydirection)
yspd = lengthdir_y(spd, awaydirection)

if distance_to_point(lastpeghit_x, lastpeghit_y) >= 850 and gravenabled
{ initstyle_longshot = true }

alarm[0] = 5

timesincelasthit = 0

lastpeghit_x = x
lastpeghit_y = y

combo = true
comboamount++
alarm[2] = 25
}
}

////////////////////////////////////

function balldraw() {
	if launched = false and mouse_check_button(mb_left) {
draw_sprite_ext(sarrow, 0, x, y, spd/12, 1, point_direction(x, y, mouse_x, mouse_y), c_white, 1)
ozingaling.sprite_index = ozingaling.chargesprite
ozingaling.image_angle = point_direction(x, y, mouse_x, mouse_y)
}

draw_self()
}

//////////////////////////////////////

function button() { //this happens in a button's step event when it is touching a cursor.
	
	if !variable_instance_exists(self, "ogsize") {
		
	if image_xscale = 1 { playsound(soundclick) }
	image_xscale = 1.001
	image_yscale = 1.001
	
	} else {
		
	if image_xscale = ogsize { playsound(soundclick) }
	image_xscale = bigsize
	image_yscale = bigsize
	
	}
	
}

//////////////////////////////////////////

function trail(fade) { //an easy way to apply a trail of afterimages to anything
	
	var trail = instance_create_layer(x, y, "Instances1", otrail)
	trail.sprite_index = sprite_index
	trail.image_xscale = image_xscale
	trail.image_yscale = image_yscale
	trail.image_angle = image_angle
	trail.fade = fade
	
}