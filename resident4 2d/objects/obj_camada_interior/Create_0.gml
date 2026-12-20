fila = [];

// Adiciona um frame para ser desenhado nesta depth no Draw desta camada
add_desenho = function(_index, _alpha = 1) {
	array_push(fila, { index: _index, alpha: _alpha });
};

draw_interior = function(_index, _alpha = 1) {
	draw_sprite_ext(spr, _index, x, y, image_xscale, image_yscale, image_angle, c_white, _alpha);
};
