var scoreparticle = instance_create_layer(pegref.x, pegref.y, layer, oscoreparticle)
scoreparticle.points = scoreadd
ogame.totalscore += scoreadd
scoreadd += scoregrowth