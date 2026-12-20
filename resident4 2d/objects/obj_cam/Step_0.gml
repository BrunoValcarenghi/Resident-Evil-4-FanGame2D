if (variable_global_exists("pausa") && global.pausa) {
	exit;
}

if (instance_exists(flw))
{
	
	xt = flw.x
	yt = flw.y

}

x += (xt - x)/25
y += (yt - y)/25

// Zoom suave da camera (aproxima ao entrar em interiores e volta pra 1.0 ao sair)
zoom = lerp(zoom, zoom_target, zoom_vel);
if (abs(zoom - zoom_target) < 0.001) {
	zoom = zoom_target;
}

camw = base_w / zoom;
camh = base_h / zoom;
camera_set_view_size(view_camera[0], camw, camh);

var _shake_x = 0;
var _shake_y = 0;

if (variable_global_exists("shake_amount") && global.shake_amount > 0) {
	
    _shake_x = random_range(-global.shake_amount, global.shake_amount);
    _shake_y = random_range(-global.shake_amount, global.shake_amount);
    
    global.shake_amount *= 0.85;
    
    if (global.shake_amount <= 0.2) {
        global.shake_amount = 0;
    }
}

camera_set_view_pos(view_camera[0], (x - (camw / 2)) + _shake_x, (y - (camh / 2)) + _shake_y);
