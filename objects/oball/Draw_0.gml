if launched = false and mouse_check_button(mb_left) {
draw_sprite_ext(sarrow, 0, x, y, spd/12, 1, point_direction(x, y, mouse_x, mouse_y), c_white, 1)
}

draw_self()