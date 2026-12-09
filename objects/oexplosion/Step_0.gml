image_xscale += growth
image_yscale = image_xscale

if image_xscale >= 0.9 { image_alpha -= 0.2 }
if image_alpha <= 0 { instance_destroy() }