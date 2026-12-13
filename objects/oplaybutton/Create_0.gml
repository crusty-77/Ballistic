if !audio_is_playing(musictitle) {
audio_stop_all()
cursor_sprite = scursor
window_set_cursor(cr_none)

playmusic(musictitle, 5.33, 55.14)
playsound(sound_ballistic)
}

alarm[0] = 17