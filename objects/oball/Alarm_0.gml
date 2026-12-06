hitstop = false
instance_destroy(pegtodelete)
var scoreparticle = instance_create_layer(x, y, layer, oscoreparticle)
scoreparticle.points = scoreadd

var sound = audio_play_sound(soundpoint, 0, false)
audio_sound_pitch(sound, pegpitch)