if position_meeting(mouse_x, mouse_y, self) {
	
	button()
	if mouse_check_button_pressed(mb_left) {
		ocharacterselect_border.x = x
		ocharacterselect_border.y = y
		
		global.character = "zingaling"
		ocharacterselectmusic.alarm[0] = 1
	}
	
} else {
	image_xscale = 1
	image_yscale = 1
}