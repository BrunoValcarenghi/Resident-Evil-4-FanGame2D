if (global.pausa) {
	if (!variable_instance_exists(id, "pausa_salva") || !pausa_salva) {
		pausa_img_speed = image_speed;
		pausa_salva = true;
	}
	image_speed = 0;
	if (alarm[0] > 0) alarm[0]++;
	exit;
} else if (variable_instance_exists(id, "pausa_salva") && pausa_salva) {
	image_speed = pausa_img_speed;
	pausa_salva = false;
}

// Guarda posicao antes do movimento para calcular velocidade real do frame (usada no empurrao)
var _frame_start_x = x;
var _frame_start_y = y;

// Timers
if (hit_flash > 0) hit_flash--;
if (attack_cooldown > 0) attack_cooldown--;
if (ranged_cooldown > 0) ranged_cooldown--;
if (spot_cooldown > 0) spot_cooldown--;
if (aggro_timer > 0) aggro_timer--;

// Knockback suave respeitando paredes e trombada com outros Ganados em pe atras
if (abs(kb_x) > 0.05 || abs(kb_y) > 0.05) {
	var _kb_spd = point_distance(0, 0, kb_x, kb_y);
	var _bateu_ganado = false;

	if (_kb_spd > 1.2) {
		var _eu = id;
		var _nx = x + kb_x;
		var _ny = y + kb_y;
		var _r_eu = col_radius;
		with (obj_enemy) {
			if (id == _eu) continue;
			if (state == enemy_state.dead || state == enemy_state.fall) continue;
			var _min_d = _r_eu + col_radius + 2;
			if (point_distance(_nx, _ny, x, y) < _min_d) {
				// Trombou no Ganado de tras: apenas freia quem voou e dispara animacao de hit no de tras (sem empurrar ele)
				if (state != enemy_state.hit && state != enemy_state.stagger && state != enemy_state.get_up) {
					set_state(enemy_state.hit, "hit");
					hit_flash = 6;
				}
				_bateu_ganado = true;
				break;
			}
		}
	}

	if (_bateu_ganado) {
		kb_x *= 0.20;
		kb_y *= 0.20;
	}

	mover_entidade_seguro(id, kb_x, kb_y);
	kb_x *= 0.80;
	kb_y *= 0.80;
} else {
	kb_x = 0;
	kb_y = 0;
}

var _player_exists = instance_exists(obj_player);
var _dist_player   = _player_exists ? point_distance(x, y, obj_player.x, obj_player.y) : 99999;

switch (state) {

	// ------------------------------------------------------------------------
	// IDLE: parado observando; patrulha quando alarm[0] acaba ou detecta player
	// ------------------------------------------------------------------------
	case enemy_state.idle: {
		image_speed = 1;
		sprite_index = get_anim_sprite("idle");

		if (_player_exists && _dist_player < detect_range) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
			if (use_spot_anim && !has_spotted && spr.spot[facing] != noone) {
				has_spotted = true;
				set_state(enemy_state.spot, "spot");
			} else {
				has_spotted = true;
				set_state(enemy_state.chase, "chase");
			}
			break;
		}

		if (alarm[0] <= 0) {
			var _ang  = irandom(359);
			var _dist = irandom_range(28, patrol_radius);
			dir1 = clamp(x + lengthdir_x(_dist, _ang), 32, room_width - 32);
			dir2 = clamp(y + lengthdir_y(_dist, _ang), 32, room_height - 32);
			alarm[0] = irandom_range(120, 200);
			set_state(enemy_state.walk, "walk");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// WALK: patrulha lenta desviando de obj_col
	// ------------------------------------------------------------------------
	case enemy_state.walk: {
		image_speed = 1;
		spd = spd_walk;

		if (_player_exists && _dist_player < detect_range) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
			if (use_spot_anim && !has_spotted && spr.spot[facing] != noone) {
				has_spotted = true;
				set_state(enemy_state.spot, "spot");
			} else {
				has_spotted = true;
				set_state(enemy_state.chase, "chase");
			}
			break;
		}

		var _dist_target = point_distance(x, y, dir1, dir2);
		if (_dist_target <= 4 || alarm[0] <= 0) {
			alarm[0] = irandom_range(60, 140);
			set_state(enemy_state.idle, "idle");
			break;
		}

		update_facing(point_direction(x, y, dir1, dir2));
		sprite_index = get_anim_sprite("walk");

		var _px = x;
		var _py = y;
		mp_potential_step_object(dir1, dir2, spd, obj_col);

		// Se travou na parede, volta para idle
		if (point_distance(_px, _py, x, y) < 0.1) {
			alarm[0] = irandom_range(30, 80);
			set_state(enemy_state.idle, "idle");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// SPOT: alerta / apontando ("¡Un forastero!") ao avistar o player
	// Os inimigos proximos so sao alertados quando a animacao de apontar termina!
	// ------------------------------------------------------------------------
	case enemy_state.spot: {
		image_speed = 1;
		if (_player_exists) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
		}
		sprite_index = get_anim_sprite("spot");

		if (image_index >= image_number - 1) {
			alertar_proximos();
			set_state(enemy_state.chase, "chase");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// CHASE: persegue o player, escolhendo melee ou ranged (se habilitado)
	// ------------------------------------------------------------------------
	case enemy_state.chase: {
		image_speed = 1;
		spd = spd_chase;

		if (!_player_exists || (_dist_player > lose_range && aggro_timer <= 0)) {
			alarm[0] = irandom_range(40, 100);
			set_state(enemy_state.idle, "idle");
			break;
		}

		var _dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);
		update_facing(_dir_to_player);

		// 1) Ataque corpo a corpo
		if (_dist_player <= attack_range && attack_cooldown <= 0) {
			attack_hit_done = false;
			set_state(enemy_state.attack, "attack");
			break;
		}

		// 2) Ao chegar perto OU acabar o tempo da rajada de corrida, volta para walk_chase!
		chase_timer--;
		if (_dist_player <= walk_chase_range || chase_timer <= 0) {
			set_state(enemy_state.walk_chase, "walk");
			break;
		}

		// 3) Ataque a distancia (para futuros inimigos arremessadores)
		if (can_ranged
		&& ranged_cooldown <= 0
		&& _dist_player >= ranged_min_range
		&& _dist_player <= ranged_max_range
		&& !collision_line(x, y, obj_player.x, obj_player.y, obj_col, false, true)) {
			ranged_fired = false;
			set_state(enemy_state.ranged, "ranged");
			break;
		}

		sprite_index = get_anim_sprite("chase");
		mp_potential_step_object(obj_player.x, obj_player.y, spd, obj_col);
		break;
	}

	// ------------------------------------------------------------------------
	// WALK_CHASE: avanca andando em direcao ao player (sprite walk, velocidade intermediaria)
	// ------------------------------------------------------------------------
	case enemy_state.walk_chase: {
		image_speed = 1;
		spd = spd_walk_chase;

		if (!_player_exists || (_dist_player > lose_range && aggro_timer <= 0)) {
			alarm[0] = irandom_range(40, 100);
			set_state(enemy_state.idle, "idle");
			break;
		}

		// Depois de um tempo andando em walk_chase, se o player ainda estiver longe, da outra rajada de chase
		walk_chase_timer--;
		if (walk_chase_timer <= 0 && _dist_player > walk_chase_range + 15) {
			set_state(enemy_state.chase, "chase");
			break;
		}

		var _dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);
		update_facing(_dir_to_player);

		// Ataque corpo a corpo
		if (_dist_player <= attack_range && attack_cooldown <= 0) {
			attack_hit_done = false;
			set_state(enemy_state.attack, "attack");
			break;
		}

		// Aponta para chamar outros inimigos em idle/walk OU aleatoriamente para provocar/falar frase
		if (use_spot_anim && spot_cooldown <= 0 && spr.spot[facing] != noone) {
			if (tem_inimigo_para_alertar() || (_dist_player > attack_range + 16 && random(1) < 0.0014)) {
				spot_cooldown = irandom_range(spot_cooldown_max, spot_cooldown_max * 2);
				set_state(enemy_state.spot, "spot");
				break;
			}
		}

		sprite_index = get_anim_sprite("walk");
		mp_potential_step_object(obj_player.x, obj_player.y, spd, obj_col);
		break;
	}

	// ------------------------------------------------------------------------
	// ATTACK: golpe corpo a corpo com janela de frames ativos
	// ------------------------------------------------------------------------
	case enemy_state.attack: {
		image_speed = 1;
		sprite_index = get_anim_sprite("attack");

		if (!attack_swing_played && image_index >= attack_hit_frame_start - 1) {
			attack_swing_played = true;
			if (array_length(sfx_swing_list) > 0) {
				audio_escolher(sfx_swing_list, 0.75, 0.92, 1.08);
			}
		}

		if (!attack_hit_done && image_index >= attack_hit_frame_start && image_index <= attack_hit_frame_end) {
			if (on_melee_hit()) {
				attack_hit_done = true;
			}
		}

		if (image_index >= image_number - 1) {
			attack_cooldown = attack_cooldown_max;
			attack_pause_timer = irandom_range(attack_pause_min, attack_pause_max);
			set_state(enemy_state.attack_pause, "idle");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// ATTACK_PAUSE: pausa de 0.5s a 1.0s apos dar um golpe
	// ------------------------------------------------------------------------
	case enemy_state.attack_pause: {
		image_speed = 1;
		sprite_index = get_anim_sprite("idle");
		if (_player_exists) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
		}

		attack_pause_timer--;
		if (attack_pause_timer <= 0) {
			if (_player_exists && _dist_player <= walk_chase_range) {
				set_state(enemy_state.walk_chase, "walk");
			} else {
				set_state(enemy_state.chase, "chase");
			}
		}
		break;
	}

	// ------------------------------------------------------------------------
	// RANGED: ataque a distancia (arremesso de machado / projetil)
	// ------------------------------------------------------------------------
	case enemy_state.ranged: {
		image_speed = 1;
		if (_player_exists && !ranged_fired) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
		}
		sprite_index = get_anim_sprite("ranged");

		if (!ranged_fired && image_index >= ranged_fire_frame) {
			ranged_fired = true;
			on_ranged_fire();
		}

		if (image_index >= image_number - 1) {
			ranged_cooldown = ranged_cooldown_max;
			set_state(enemy_state.chase, "chase");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// HIT: reacao curta ao levar tiro (idle_hit ou chase_hit)
	// ------------------------------------------------------------------------
	case enemy_state.hit: {
		image_speed = 1;
		var _hit_key = hit_from_combat ? "chase_hit" : "idle_hit";
		sprite_index = get_anim_sprite(_hit_key);

		if (image_index >= image_number - 1) {
			set_state(enemy_state.chase, "chase");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// STAGGER: cambaleando / atordoado (janela pro chute do Leon!)
	// ------------------------------------------------------------------------
	case enemy_state.stagger: {
		image_speed = 1;
		sprite_index = get_anim_sprite("stagger");

		stagger_timer--;
		if (stagger_timer <= 0) {
			set_state(enemy_state.chase, "chase");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// FALL: caindo no chao (se is_dying -> dead; senao -> espera e get_up)
	// ------------------------------------------------------------------------
	case enemy_state.fall: {
		var _fall_key = (head_exploded && spr.headshot[facing] != noone) ? "headshot" : "fall";
		sprite_index = get_anim_sprite(_fall_key);

		// Segundo jato de sangue do pescoco enquanto desaba sem cabeca
		if (head_exploded && !head_spurt_done && image_index >= 3) {
			head_spurt_done = true;
			spawn_sangue(ef_blood_head, x, y - 6);
		}

		if (image_index >= image_number - 1) {
			image_index = image_number - 1;
			image_speed = 0;

			if (!fall_thud_played) {
				fall_thud_played = true;
				audio_escolher(sfx_death_list, 0.7, 0.9, 1.05);
			}

			if (is_dying) {
				state = enemy_state.dead;
				spawn_drop();
			} else {
				down_timer--;
				if (down_timer <= 0) {
					set_state(enemy_state.get_up, "get_up");
				}
			}
		}
		break;
	}

	// ------------------------------------------------------------------------
	// GET_UP: levantando do chao depois de cair vivo
	// ------------------------------------------------------------------------
	case enemy_state.get_up: {
		image_speed = 1;
		sprite_index = get_anim_sprite("get_up");

		if (image_index >= image_number - 1) {
			set_state(enemy_state.chase, "chase");
		}
		break;
	}

	// ------------------------------------------------------------------------
	// DEAD: fica no chao um tempo e some aos poucos
	// ------------------------------------------------------------------------
	case enemy_state.dead: {
		image_speed = 0;
		dead_timer--;
		if (dead_timer <= 0) {
			image_alpha -= 0.02;
			if (image_alpha <= 0) {
				instance_destroy();
			}
		}
		break;
	}
}

// Frases aleatorias do inimigo apenas quando estiver a <= 100px do player (e fora de idle/morto)
if (state != enemy_state.idle && state != enemy_state.dead && !(state == enemy_state.fall && is_dying)) {
	if (array_length(sfx_voice_list) > 0) {
		if (voice_timer > 0) voice_timer--;
		if (voice_timer <= 0 && _player_exists && _dist_player <= 100) {
			if (tocar_voz(sfx_voice_list, 0.85, false, 100, irandom_range(1600, 2800), false) != -1) {
				voice_timer = irandom_range(210, 420); // ~3.5s a 7s apos realmente falar
			} else {
				voice_timer = irandom_range(45, 90); // Outro do grupo falou agora; tenta de novo em breve
			}
		}
	}
}

// Passos do inimigo (walk / walk_chase / chase) com atenuacao pela distancia ate o player
if (state == enemy_state.walk || state == enemy_state.walk_chase || state == enemy_state.chase) {
	step_sfx_timer--;
	if (step_sfx_timer <= 0) {
		var _max_hear = 220;
		if (_player_exists && _dist_player < _max_hear) {
			var _atten = 1 - (_dist_player / _max_hear);
			var _base_vol = (state == enemy_state.chase) ? 0.24 : ((state == enemy_state.walk_chase) ? 0.19 : 0.14);
			audio_escolher(sfx_step_list, _base_vol * _atten, 0.88, 1.0);
		}
		step_sfx_timer = (state == enemy_state.chase) ? 20 : ((state == enemy_state.walk_chase) ? 26 : 32);
	}
} else {
	step_sfx_timer = 0;
}

// Botao de chute quando o inimigo esta em stagger e o player esta perto
mostrar_chute = (state == enemy_state.stagger && _player_exists && distance_to_object(obj_player) < 10);

if (mostrar_chute) {
	desenho_tecla_timer = lerp(desenho_tecla_timer, 20, 0.2);
} else if (desenho_tecla_timer > 0) {
	desenho_tecla_timer = lerp(desenho_tecla_timer, 0, 0.25);
	if (desenho_tecla_timer < 0.2) desenho_tecla_timer = 0;
}

// Velocidade real deste frame para o sistema de empurrao entre entidades
vel_x = x - _frame_start_x;
vel_y = y - _frame_start_y;

// Profundidade top-down (caidos em fall e mortos ficam por baixo do player)
depth = (state == enemy_state.dead || state == enemy_state.fall) ? (-y + 50) : -y;
