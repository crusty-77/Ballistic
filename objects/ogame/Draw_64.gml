draw_set_font(fontscore)

draw_text(room_width - 320, room_height - 150, "POINTS: " + string(points) )

//(room_width - 300, 150, "AMMO: " + string(balls) + "/" + string(maxballs) )
draw_sprite(sammoslot, 0, room_width - 300, 150)
draw_sprite(sammoslot, 0, room_width - 200, 150)
draw_sprite(sammoslot, 0, room_width - 100, 150)
///////////////////////////////////////////
if balls > 0 { draw_sprite(sball_urchin, 0, room_width - 300, 150) }
if balls > 1 { draw_sprite(sball_urchin, 0, room_width - 200, 150) }
if balls > 2 { draw_sprite(sball_urchin, 0, room_width - 100, 150) }
///////////////////////////////////////////
draw_sprite_stretched(sblack, 0, room_width - 340, 220, 270, 35)
draw_sprite_stretched(swhite, 0, room_width - 340, 220, 270-(alarm[0]*2.25), 35)

draw_text(150, room_height - 150, "TIME: " + string(time) )
