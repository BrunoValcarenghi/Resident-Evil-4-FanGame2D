if (global.pausa) {
	image_speed = 0;
	exit;
}

// Timers
if (hit_flash > 0) hit_flash--;
if (attack_cooldown > 0) attack_cooldown--;
if (ranged_cooldown > 0) ranged_cooldown--;

// Knockback suave respeitando paredes
if (abs(kb_x) > 0.05 || abs(kb_y) > 0.05) {
	move_step(kb_x, kb_y);
	kb_x *= 0.75;
	kb_y *= 0.75;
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
				alertar_proximos();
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
				alertar_proximos();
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
	// ------------------------------------------------------------------------
	case enemy_state.spot: {
		image_speed = 1;
		if (_player_exists) {
			update_facing(point_direction(x, y, obj_player.x, obj_player.y));
		}
		sprite_index = get_anim_sprite("spot");

		if (image_index >= image_number - 1) {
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

		if (!_player_exists || _dist_player > lose_range) {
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

		// 2) Ataque a distancia (para futuros inimigos arremessadores)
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

		// Separacao suave entre inimigos para nao empilhar
		var _other = instance_place(x, y, obj_enemy);
		if (_other != noone && _other.state != enemy_state.dead && _other.state != enemy_state.fall) {
			var _push_dir = point_direction(_other.x, _other.y, x, y);
			move_step(lengthdir_x(0.5, _push_dir), lengthdir_y(0.5, _push_dir));
		}
		break;
	}

	// ------------------------------------------------------------------------
	// ATTACK: golpe corpo a corpo com janela de frames ativos
	// ------------------------------------------------------------------------
	case enemy_state.attack: {
		image_speed = 1;
		sprite_index = get_anim_sprite("attack");

		if (!attack_hit_done && image_index >= attack_hit_frame_start && image_index <= attack_hit_frame_end) {
			if (on_melee_hit()) {
				attack_hit_done = true;
			}
		}

		if (image_index >= image_number - 1) {
			attack_cooldown = attack_cooldown_max;
			set_state(enemy_state.chase, "chase");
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
		sprite_index = get_anim_sprite("fall");

		if (image_index >= image_number - 1) {
			image_index = image_number - 1;
			image_speed = 0;

			if (is_dying) {
				state = enemy_state.dead;
				audio_random(sfx_death);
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

// Botao de chute quando o inimigo esta em stagger e o player esta perto
mostrar_chute = (state == enemy_state.stagger && _player_exists && distance_to_object(obj_player) < 10);

if (mostrar_chute) {
	desenho_tecla_timer = lerp(desenho_tecla_timer, 20, 0.2);
} else if (desenho_tecla_timer > 0) {
	desenho_tecla_timer = lerp(desenho_tecla_timer, 0, 0.25);
	if (desenho_tecla_timer < 0.2) desenho_tecla_timer = 0;
}

// Profundidade top-down (caidos em fall e mortos ficam por baixo do player)
depth = (state == enemy_state.dead || state == enemy_state.fall) ? (-y + 50) : -y;
