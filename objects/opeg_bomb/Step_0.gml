if move {
y += yspd
yspd -= 0.5
if yspd <= 0 { yspd = 0 move = false }
}