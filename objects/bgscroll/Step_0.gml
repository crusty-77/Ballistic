if move {
bgposition += yspd
layer_y("Background", bgposition)
yspd -= 0.5
if yspd <= 0 { yspd = 0 move = false }
}