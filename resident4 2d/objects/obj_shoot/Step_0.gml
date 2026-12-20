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

// Colisao com paredes (ignora obj_col_objeto: mesas/mobilias baixas deixam o tiro passar por cima)
var _col_hit = instance_place(x, y, obj_col);
if (_col_hit != noone) {
	var _bloqueia_tiro = (_col_hit.object_index != obj_col_objeto);
	if (!_bloqueia_tiro) {
		var _lista_col = ds_list_create();
		var _n = instance_place_list(x, y, obj_col, _lista_col, false);
		for (var _i = 0; _i < _n; _i++) {
			if (_lista_col[| _i].object_index != obj_col_objeto) {
				_bloqueia_tiro = true;
				break;
			}
		}
		ds_list_destroy(_lista_col);
	}
	if (_bloqueia_tiro) {
		instance_destroy();
		exit;
	}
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
