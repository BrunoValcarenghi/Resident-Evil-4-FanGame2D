function facada(){
	image_speed = knife_anim_speed;
	if (image_index <= 3) knife_dir = point_direction(x, y, mouse_x, mouse_y);

	// Janela ativa da lamina: acerta multiplos inimigos (e corvos) no cone a frente do Leon
	if (image_index >= knife_hit_start && image_index <= knife_hit_end) {
		var _px    = x;
		var _py    = y;
		var _dir   = knife_dir;
		var _range = knife_range;
		var _half  = knife_half_angle;
		var _dmg   = knife_damage;
		var _hits  = knife_hit_list;
		var _stagger = knife_stagger;
		var _acertou_algo = false;

		with (obj_enemy) {
			if (state == enemy_state.dead) continue;
			if (state == enemy_state.fall && is_dying) continue;
			if (array_contains(_hits, id)) continue;

			var _d = point_distance(_px, _py, x, y);
			if (_d <= _range) {
				var _ang_to = point_direction(_px, _py, x, y);
				// Muito colado (<= 14px) ou dentro do arco frontal da faca
				if (_d <= 14 || abs(angle_difference(_ang_to, _dir)) <= _half) {
					array_push(_hits, id);
					take_damage(_dmg, _px, _py, _stagger, false);
					_acertou_algo = true;
				}
			}
		}

		// Tambem acerta corvos no alcance da faca
		with (obj_corvo) {
			if (array_contains(_hits, id)) continue;
			var _d = point_distance(_px, _py, x, y);
			if (_d <= _range) {
				var _ang_to = point_direction(_px, _py, x, y);
				if (_d <= 14 || abs(angle_difference(_ang_to, _dir)) <= _half) {
					array_push(_hits, id);
					instance_create_layer(x, y, "itens", obj_drop, { item: item_sorteado });
					instance_destroy();
					_acertou_algo = true;
				}
			}
		}

		if (_acertou_algo) {
			audio_tocar(sfx_flesh_hit, "sfx", 0.9, false, 0.94, 1.06);
		}
	}

	// Fim da animacao (protegido contra wrap quando image_speed > 1)
	var _step_inc = image_speed * (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps));
	if (image_index + _step_inc >= image_number) {
		image_speed = 1;
		image_index = 0;
		knife_hit_list = [];
		state = key_aim ? player_state.aim : player_state.idle;
	}
}
