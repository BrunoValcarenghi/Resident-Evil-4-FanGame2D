if (place_meeting(x, y, obj_col)) {
	instance_destroy();
	exit;
}

// Destroi o tiro ao sair da tela (camera) + margem de 64 pixels
var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam);
var _vy = camera_get_view_y(_cam);
var _vw = camera_get_view_width(_cam);
var _vh = camera_get_view_height(_cam);
var _margem = 64;

if (x < _vx - _margem || x > _vx + _vw + _margem
|| y < _vy - _margem || y > _vy + _vh + _margem) {
	instance_destroy();
}
