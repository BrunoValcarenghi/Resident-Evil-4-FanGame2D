base_w = 640;
base_h = 360;
camw   = base_w;
camh   = base_h;

zoom        = 1.0;  // zoom atual (1.0 = normal, > 1.0 = aproximado)
zoom_target = 1.0;  // zoom alvo (ajustado por casas/interiores)
zoom_vel    = 0.06; // suavidade da transicao de zoom

if instance_exists(obj_player) flw = obj_player
else flw = noone

if flw != noone{

	 x = flw.x
	 y = flw.y

}

xt = x
yt = y
