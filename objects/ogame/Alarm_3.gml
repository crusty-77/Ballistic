var sound = audio_play_sound(soundpoint, 0, false)
audio_sound_pitch(sound, pegpitch)
pegpitch += 0.02
scoreadd += 0
alarm[0] -= 8
if alarm[0] < 1 { alarm[0] = 1 }