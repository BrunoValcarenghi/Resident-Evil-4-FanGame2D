depth = -y - 10

if (global.pausa) {
	if (!variable_instance_exists(id, "pausa_salva") || !pausa_salva) {
		pausa_speed = speed;
		pausa_salva = true;
	}
	speed = 0;
	exit;
} else if (variable_instance_exists(id, "pausa_salva") && pausa_salva) {
	speed = pausa_speed;
	pausa_salva = false;
}

if (place_meeting(x, y, obj_col)) {
	instance_destroy();
	exit;
}

// Destroi o tiro ao sair da tela (camera) + margem de 16 pixels
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam);
var _vy = camera_get_view_y(_cam);
var _vw = camera_get_view_width(_cam);
var _vh = camera_get_view_height(_cam);
var _margem = 16;

if (x < _vx - _margem || x > _vx + _vw + _margem
|| y < _vy - _margem || y > _vy + _vh + _margem) {
	instance_destroy();
}
