attachpointx = ozingaling.x
attachpointy = ozingaling.y
anchor = point_direction(x, y, attachpointx, attachpointy)

xspd = lengthdir_x(swingspd, anchor+90)
yspd = lengthdir_y(swingspd, anchor+90)

if x > attachpointx { swingspd += swingaccel }
else { swingspd -= swingaccel }

x += xspd
y += yspd