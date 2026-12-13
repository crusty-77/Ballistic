var vol = round(audio_get_master_gain(0)*10)

draw_self()
draw_set_font(fontdefault)
draw_set_color(c_white)
draw_text(x+35, y+25, vol )