if (!instance_exists(casa)) {
	casa = instance_nearest(x, y, obj_primeira_casa);
}

var _a = 0;
if (instance_exists(casa) && variable_instance_exists(casa, "get_alpha_sala")) {
	_a = casa.get_alpha_sala(sala);
}

if (_a > 0.005) {
	if (!variable_global_exists("pausa") || !global.pausa) {
		brilho_timer += vel_brilho;
	}

	var _onda;
	if (efeito_fogo) {
		// Soma de dois senos fora de fase para tremular irregular como chama de lareira
		_onda = (sin(brilho_timer) * 0.65 + sin(brilho_timer * 2.73) * 0.35 + 1) * 0.5;
		var _cor_fogo = (image_blend == c_white) ? #AF5E4F : image_blend;
		gpu_set_fog(true, _cor_fogo, 0, 0);
		gpu_set_blendmode(bm_add);
	} else {
		// Seno normalizado [0..1] mapeado exatamente entre minbrilho e maxbrilho
		_onda = (sin(brilho_timer) + 1) * 0.5;
	}

	var _brilho = lerp(minbrilho, maxbrilho, _onda);

	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha * _a * _brilho);

	if (efeito_fogo) {
		gpu_set_blendmode(bm_normal);
		gpu_set_fog(false, c_white, 0, 0);
	}
}
