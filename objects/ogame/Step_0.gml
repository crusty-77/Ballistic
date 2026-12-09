if canspawnball and balls > 0 {
canspawnball = false
if global.character = "frickface" { instance_create_layer(ozingaling.x, ozingaling.y, layer, oball_bomb) }
if global.character = "yomo" { instance_create_layer(ozingaling.x, ozingaling.y, layer, oball_yomo) }
if global.character = "zingaling" { instance_create_layer(ozingaling.x, ozingaling.y, layer, oball_urchin) }
}