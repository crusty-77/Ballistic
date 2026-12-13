draw_self()
draw_set_font(fontdesc)
draw_set_color(c_lime)
if sprite_index != snothing {
	draw_text(x-string_width("HIGHSCORE: "+string(highscore))/2,
	y-150, "HIGHSCORE: "+string(highscore))
}