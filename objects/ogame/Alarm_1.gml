if timer {
time--
if time <= 10 { playsound(soundtimer) }
if time < 0 { room = Room_Title }
alarm[1] = 60
}