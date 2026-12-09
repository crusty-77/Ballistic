x += xspd
y += yspd
yspd += grav

image_alpha -= 0.02
if image_alpha <= 0 { instance_destroy() }