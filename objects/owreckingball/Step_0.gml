attachpointx = ozingaling.x
attachpointy = ozingaling.y
anchor = point_direction(x, y, attachpointx, attachpointy)

xspd = lengthdir_x(swingspd, anchor+90)
yspd = lengthdir_y(swingspd, anchor+90)

image_angle = anchor

if x > attachpointx { swingspd += swingaccel }
else { swingspd -= swingaccel }

x += xspd
y += yspd

if fade { image_alpha -= 0.1 }
if image_alpha <= 0 { instance_destroy() }