draw_sprite(ssideUI, 0, room_width-384, 0)

draw_set_font(fontscore)
draw_set_colour(c_lime)

draw_sprite(sscorebox, 0, 100, 125)
draw_text(room_width - 320, room_height - 125, totalscore )

draw_set_colour(c_white)

draw_sprite(sammothing, 0, room_width-365, 20)
draw_sprite_stretched(sblack, 0, room_width - 340, 260, 270, 35)
draw_sprite_stretched(swhite, 0, room_width - 340, 260, 270-(alarm[0]*2.75), 35)
//(room_width - 300, 150, "AMMO: " + string(balls) + "/" + string(maxballs) )
draw_sprite(sammoslot, 0, room_width - 300, 210)
draw_sprite(sammoslot, 0, room_width - 200, 210)
draw_sprite(sammoslot, 0, room_width - 100, 210)
///////////////////////////////////////////
if balls > 0 { draw_sprite(ballsprite, 0, room_width - 300, 210) }
if balls > 1 { draw_sprite(ballsprite, 0, room_width - 200, 210) }
if balls > 2 { draw_sprite(ballsprite, 0, room_width - 100, 210) }
///////////////////////////////////////////

draw_sprite(stimerframe, 0, 350, 180)
draw_set_font(fonttime)
draw_set_colour(c_red)
draw_text(room_width - 320, 435, "00:" + string(time) )
///////////////////////////////////////////

draw_sprite(abilitysprite, 0, room_width - 320, 550)

if ozingaling.abilitycan = false {
draw_set_font(fontcooldown)
draw_set_color(c_white)
draw_sprite(sabilityrender_cooldown, 0, room_width - 320, 550)
draw_text((room_width - 175) - string_width(ozingaling.alarm[1]/60)/2, 610, ozingaling.alarm[1]/60)
}

if ozingaling.abilitycan = true {
draw_sprite(sUIthingy, 0, 710, 220)
}
