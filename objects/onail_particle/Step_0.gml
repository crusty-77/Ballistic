x += xspd
y += yspd
yspd += grav
image_angle += xspd

if fade { image_alpha -= 0.05 }
if image_alpha <= 0 { instance_destroy() }