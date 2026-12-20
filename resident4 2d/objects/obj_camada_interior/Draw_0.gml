// Se o objeto dono (ex: obj_primeira_casa) nao existir mais, limpa esta camada
if (dono != noone && !instance_exists(dono)) {
	instance_destroy();
	exit;
}

if (dono != noone) {
	x = dono.x;
	y = dono.y;
	if (spr == noone) spr = dono.sprite_index;
}

if (spr != noone) {
	var _len = array_length(fila);
	for (var _i = 0; _i < _len; _i++) {
		var _item = fila[_i];
		draw_interior(_item.index, _item.alpha);
	}
}

// Limpa a fila para o proximo frame
array_resize(fila, 0);

// Callback opcional (ex: filtro atmosferico acima do player e paredes)
if (variable_instance_exists(id, "desenhar_extra") && is_method(desenhar_extra)) {
	desenhar_extra();
}
