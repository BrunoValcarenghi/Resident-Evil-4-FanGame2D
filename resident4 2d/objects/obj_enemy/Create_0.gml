// ============================================================================
// obj_enemy (OBJETO PAI DE TODOS OS INIMIGOS)
// Filhos (ex: obj_ganado1, futuros arremessadores de machado, etc.) chamam
// event_inherited() no Create e sobrescrevem apenas stats, sprites e hooks!
// ============================================================================

// Estados compartilhados por todos os inimigos
enum enemy_state {
	idle,
	walk,
	spot,         // Alerta / Apontando ao ver o player pela 1a vez
	chase,        // Correndo atras do player
	walk_chase,   // Andando em direcao ao player (sprite walk, velocidade intermediaria)
	attack,       // Ataque corpo a corpo
	attack_pause, // Pausa de 0.5s a 1s apos atacar
	ranged,       // Ataque a distancia (pronto para arremessadores de machado!)
	hit,          // Reacao curta ao levar tiro (idle_hit ou chase_hit)
	stagger,      // Cambaleando / atordoado (janela pro chute do Leon)
	fall,         // Caindo no chao (vivo ou morrendo)
	get_up,       // Levantando do chao (quando caiu vivo)
	dead          // Morto no chao (fade out e destroy)
}

// --- ATRIBUTOS BASE (sobrescrever nos filhos; escala RE4 2005: 1.0 firepower = 150 dmg) ---
max_hp = 750;
hp = max_hp;
damage_amount = 300; // 1.25 barras de dano base (Rank neutro do RE4)

spd_walk       = 0.50;
spd_walk_chase = 0.72; // Velocidade intermediaria andando atras do player
spd_chase      = 1.35; // Sprint rapido em rajadas mais longas
spd = spd_walk;

// Colisao fisica entre entidades (inimigos <-> inimigos e inimigos <-> player)
col_radius = 7;
push_mass  = 1.0;
vel_x      = 0;
vel_y      = 0;

// Hitbox da cabeca relativa a (x, y) para tiros na cabeca / critico (cada filho pode ajustar)
head_box          = { left: -7, right: 7, top: -16, bottom: -5 };
headshot_dmg_mult = 1.5;  // Bonus de dano ao acertar a cabeca (quando nao da critico letal)
can_be_insta_crit = true; // Inimigos comuns podem tomar critico letal na cabeca; futuros bosses usam false

// Deteccao e patrulha
detect_range       = 160;
lose_range         = 600;
walk_chase_range   = 65;  // Perto do Leon diminui do sprint para o walk_chase
chase_timer        = 0;   // Duracao maxima da rajada de chase antes de voltar pra walk_chase
walk_chase_timer   = 0;   // Tempo em walk_chase antes de poder dar outra rajada de chase
alert_radius        = 500;  // Raio em que outros inimigos sao alertados quando este aponta (spot)
damage_alert_radius = 50;   // Raio bem proximo: se este levar tiro, o aliado mais perto (<= 50px) aponta e chama o resto!
hearing_mult        = 1.0;  // Multiplicador de audicao de tiros (futuro Garrador pode usar 2.5+)
aggro_timer         = 0;    // Mantem perseguicao por alguns segundos ao ser alertado/atingido de longe
patrol_radius    = 80;
use_spot_anim    = true; // Se true, toca animacao "spot" na 1a vez que ve o player ou ao chamar outros
has_spotted      = false;
spot_cooldown    = 0;
spot_cooldown_max = 300; // ~5s entre apontadas para nao spammar fala/animacao

// Ataque corpo a corpo (melee)
attack_range           = 24;
attack_hit_range       = 32;
attack_hit_frame_start = 8;
attack_hit_frame_end   = 11;
attack_cooldown_max    = 45;
attack_cooldown        = 0;
attack_hit_done        = false;
attack_swing_played    = false;
fall_thud_played       = false;
attack_pause_min       = round(0.5 * game_get_speed(gamespeed_fps)); // 0.5s
attack_pause_max       = round(1.0 * game_get_speed(gamespeed_fps)); // 1.0s
attack_pause_timer     = 0;

// Ataque a distancia (pronto para inimigos que arremessam machado/projeteis)
can_ranged          = false;
ranged_min_range    = 65;
ranged_max_range    = 155;
ranged_fire_frame   = 8;
ranged_cooldown_max = 120;
ranged_cooldown     = 0;
ranged_fired        = false;

// Reacao a dano / Stagger / Knockdown
stagger_threshold = 2;    // Quantidade de impacto acumulada para entrar em stagger
stagger_meter     = 0;
stagger_duration  = 150;  // ~2.5s de janela pro chute
stagger_timer     = 0;

down_duration = 45;       // Tempo deitado antes de levantar (quando derrubado vivo)
down_timer    = 0;
dead_timer    = 300;      // Tempo no chao antes de sumir ao morrer
is_dying      = false;
head_exploded = false;    // True quando morre com a cabeca estourada (usa spr.headshot)
head_spurt_done = false;
drop_spawned  = false;

hit_flash = 0;
hit_from_combat = false;  // Define se usa idle_hit ou chase_hit
kb_x = 0;
kb_y = 0;

// Drops (cada filho configura sua tabela)
drop_chance = 0.7;
possiveis_drops = [];

// Sons do inimigo (cada filho pode sobrescrever com vozes proprias!)
sfx_hit_list         = [sfx_impact];
sfx_death_list       = [sfx_body_fall_1, sfx_body_fall_2]; // Som do corpo batendo no chao ao cair
sfx_swing_list       = []; // Whoosh da arma ao golpear (ex: machado)
sfx_melee_hit_list   = []; // Som do golpe acertando o Leon
sfx_step_list        = [sfx_leon_step_1, sfx_leon_step_2, sfx_leon_step_3];
sfx_spot_list        = []; // Vozes ao apontar ("Un forastero!", "Ahi esta!", etc.)
sfx_attack_list      = []; // Grunhidos curtos ao atacar
sfx_voice_list       = []; // Frases aleatorias durante o combate ("Detras de ti!", etc.)
sfx_hit_voice_list   = []; // Grunhidos de dor / reacoes ao levar dano
sfx_death_voice_list = []; // Gritos de morte / "Lord Saddler..." ao morrer

step_sfx_timer  = irandom_range(10, 26);
voice_timer     = irandom_range(90, 240); // ~1.5s a 4s iniciais ao entrar em combate
voice_sound_id  = -1; // Evita o mesmo inimigo falar duas frases por cima uma da outra

// Cooldown global compartilhado entre inimigos para evitar varios gritando ao mesmo tempo em grupo
if (!variable_global_exists("enemy_next_voice_ms")) global.enemy_next_voice_ms = 0;
if (!variable_global_exists("enemy_next_spot_ms"))  global.enemy_next_spot_ms  = 0;

// Helper para tocar voz do inimigo com atenuacao de distancia e controle de grupo
// _grupo_gap_ms > 0 impede outros inimigos de falarem por cima durante esse intervalo (em ms)
tocar_voz = function(_lista, _vol = 0.9, _interromper = false, _max_dist = 100, _grupo_gap_ms = 0, _eh_spot = false) {
	if (!is_array(_lista) || array_length(_lista) <= 0) return -1;
	if (!_interromper && voice_sound_id != -1 && audio_is_playing(voice_sound_id)) return -1;

	// Controle de grupo para evitar varios ganados falando/gritando ao mesmo tempo
	if (_grupo_gap_ms > 0) {
		var _agora = current_time;
		if (_eh_spot) {
			if (_agora < global.enemy_next_spot_ms) return -1;
		} else {
			if (_agora < global.enemy_next_voice_ms) return -1;
		}
	}

	var _atten = 1;
	if (instance_exists(obj_player)) {
		var _d = point_distance(x, y, obj_player.x, obj_player.y);
		if (_d > _max_dist) return -1;
		_atten = clamp(1 - (_d / max(_max_dist * 1.4, 140)), 0.25, 1);
	}
	if (_interromper && voice_sound_id != -1 && audio_is_playing(voice_sound_id)) {
		audio_stop_sound(voice_sound_id);
	}
	voice_sound_id = audio_escolher(_lista, _vol * _atten, 0.95, 1.05, "voice");

	if (_grupo_gap_ms > 0 && voice_sound_id != -1) {
		if (_eh_spot) {
			global.enemy_next_spot_ms = current_time + _grupo_gap_ms;
			// Tambem segura falas aleatorias do grupo logo apos um spot
			global.enemy_next_voice_ms = max(global.enemy_next_voice_ms, current_time + _grupo_gap_ms);
		} else {
			global.enemy_next_voice_ms = current_time + _grupo_gap_ms;
		}
	}
	return voice_sound_id;
};

// Direcao: 0 = down (_d), 1 = side-down (_sd), 2 = side-top (_st)
facing = 0;

// Estado e patrulha iniciais
depth = -y;
state = enemy_state.idle;
dir1  = x;
dir2  = y;
alarm[0] = irandom_range(40, 100);

// para desenho
desenho_tecla_timer = 0;
mostrar_chute = false;

// Tabela de sprites por animacao [d, sd, st] (preenchida nos filhos)
spr = {
	idle:      [noone, noone, noone],
	walk:      [noone, noone, noone],
	spot:      [noone, noone, noone],
	chase:     [noone, noone, noone],
	attack:    [noone, noone, noone],
	ranged:    [noone, noone, noone],
	idle_hit:  [noone, noone, noone],
	chase_hit: [noone, noone, noone],
	stagger:   [noone, noone, noone],
	fall:      [noone, noone, noone],
	headshot:  [noone, noone, noone],
	get_up:    [noone, noone, noone]
};

// ============================================================================
// METODOS AUXILIARES E HOOKS (podem ser sobrescritos pelos filhos)
// ============================================================================

// Retorna o sprite da animacao na direcao atual, com fallback seguro para idle
get_anim_sprite = function(_key) {
	if (variable_struct_exists(spr, _key)) {
		var _arr = spr[$ _key];
		if (is_array(_arr) && _arr[facing] != noone) {
			return _arr[facing];
		}
	}
	if (spr.idle[facing] != noone) return spr.idle[facing];
	return sprite_index;
};

// Troca de estado reiniciando animacao quando necessario
set_state = function(_new_state, _anim_key = "") {
	state = _new_state;
	image_index = 0;
	image_speed = 1;
	var _fps = game_get_speed(gamespeed_fps);
	if (_new_state == enemy_state.chase) {
		chase_timer = irandom_range(round(4.0 * _fps), round(7.5 * _fps)); // 4s ate 7.5s correndo (ou ate chegar perto do player)
	} else if (_new_state == enemy_state.walk_chase) {
		walk_chase_timer = irandom_range(round(1.5 * _fps), round(2.8 * _fps)); // 1.5s a 2.8s andando antes de correr de novo
	} else if (_new_state == enemy_state.spot) {
		tocar_voz(sfx_spot_list, 1.0, true, 360, 900, true); // Apontando pode falar de longe, mas evita varios gritando juntos
	} else if (_new_state == enemy_state.attack) {
		attack_swing_played = false;
		if (random(1) < 0.55) tocar_voz(sfx_attack_list, 0.9, false, 100, 250, false);
	} else if (_new_state == enemy_state.fall) {
		fall_thud_played = false;
	}
	if (_anim_key != "") {
		var _s = get_anim_sprite(_anim_key);
		if (_s != noone) sprite_index = _s;
	}
};

// Atualiza direcao (facing 0=_d, 1=_sd, 2=_st + image_xscale) a partir de um angulo
update_facing = function(_angle) {
	if (_angle >= 240 && _angle <= 300) {
		facing = 0;
	} else if (_angle > 20 && _angle < 160) {
		facing = 2;
		image_xscale = (_angle <= 90) ? 1 : -1;
	} else {
		facing = 1;
		image_xscale = (_angle <= 90 || _angle >= 270) ? 1 : -1;
	}
};

// Move respeitando colisao com obj_col
move_step = function(_dx, _dy) {
	if (!place_meeting(x + _dx, y, obj_col)) {
		x += _dx;
	}
	if (!place_meeting(x, y + _dy, obj_col)) {
		y += _dy;
	}
};

// Verifica se existe algum outro inimigo por perto que ainda nao viu o player
tem_inimigo_para_alertar = function() {
	var _ox = x;
	var _oy = y;
	var _raio = alert_radius;
	var _eu = id;
	var _achou = false;

	with (obj_enemy) {
		if (id != _eu
		&& (state == enemy_state.idle || state == enemy_state.walk)
		&& point_distance(x, y, _ox, _oy) <= _raio) {
			_achou = true;
			break;
		}
	}
	return _achou;
};

// Alerta outros inimigos num raio de distancia (usado no fim do spot ou ao levar tiro)
alertar_proximos = function(_raio_custom = -1) {
	var _ox = x;
	var _oy = y;
	var _raio = (_raio_custom >= 0) ? _raio_custom : alert_radius;
	var _eu = id;

	with (obj_enemy) {
		if (id != _eu
		&& (state == enemy_state.idle || state == enemy_state.walk)
		&& point_distance(x, y, _ox, _oy) <= _raio) {
			has_spotted = true;
			aggro_timer = 240; // ~4s perseguindo mesmo se o player estiver alem de lose_range
			if (instance_exists(obj_player)) {
				update_facing(point_direction(x, y, obj_player.x, obj_player.y));
			}
			set_state(enemy_state.chase, "chase");
		}
	}
};

// Quando este inimigo leva dano, o aliado mais proximo (<= _raio, padrao 50px) entra em "spot" (aponta)
// e ao terminar de apontar alerta todos os outros dentro de alert_radius!
alertar_mais_proximo_com_spot = function(_raio_custom = -1) {
	var _ox = x;
	var _oy = y;
	var _raio = (_raio_custom >= 0) ? _raio_custom : damage_alert_radius;
	var _eu = id;
	var _mais_perto = noone;
	var _menor_dist = _raio + 1;

	with (obj_enemy) {
		if (id != _eu && (state == enemy_state.idle || state == enemy_state.walk)) {
			var _d = point_distance(x, y, _ox, _oy);
			if (_d <= _raio && _d < _menor_dist) {
				_menor_dist = _d;
				_mais_perto = id;
			}
		}
	}

	if (_mais_perto != noone) {
		with (_mais_perto) {
			has_spotted = true;
			aggro_timer = 240;
			if (instance_exists(obj_player)) {
				update_facing(point_direction(x, y, obj_player.x, obj_player.y));
			}
			if (use_spot_anim && spr.spot[facing] != noone) {
				set_state(enemy_state.spot, "spot");
			} else {
				set_state(enemy_state.chase, "chase");
			}
		}
	}
};

// Hook de acerto corpo a corpo (filhos podem sobrescrever para efeitos extras)
on_melee_hit = function() {
	if (instance_exists(obj_player)) {
		var _d = point_distance(x, y, obj_player.x, obj_player.y);
		if (_d <= attack_hit_range && !obj_player.invencible) {
			if (array_length(sfx_melee_hit_list) > 0) {
				audio_escolher(sfx_melee_hit_list, 0.85, 0.92, 1.08);
			}
			damage(damage_amount);
			return true;
		}
	}
	return false;
};

// Hook de disparo a distancia (filhos arremessadores sobrescrevem para criar o machado/projetil)
on_ranged_fire = function() {
	// Implementar nos filhos com can_ranged = true
};

// Dropa um item aleatorio da tabela possiveis_drops
spawn_drop = function() {
	if (drop_spawned) exit;
	drop_spawned = true;

	if (array_length(possiveis_drops) <= 0) exit;
	if (random(1) > drop_chance) exit;

	var _template = possiveis_drops[irandom(array_length(possiveis_drops) - 1)];
	var _drop_item = variable_clone(_template);
	var _target_layer = layer_exists("itens") ? "itens" : layer;
	instance_create_layer(x, y, _target_layer, obj_drop, { item: _drop_item });
};

// Verifica se um projetil (other) atingiu a hitbox da cabeca do inimigo
// _permitir_inicio_queda = true permite upgrade de headshot quando um pellet da mesma rajada acabou de iniciar a queda (frames 0..2)
acertou_cabeca = function(_proj, _permitir_inicio_queda = false) {
	if (state == enemy_state.dead || head_exploded) return false;
	if (state == enemy_state.fall) {
		if (!_permitir_inicio_queda || image_index >= 3) return false;
	}
	if (!is_struct(head_box)) return false;

	var _hl = x + head_box.left;
	var _ht = y + head_box.top;
	var _hr = x + head_box.right;
	var _hb = y + head_box.bottom;

	if (rectangle_in_rectangle(_proj.bbox_left, _proj.bbox_top, _proj.bbox_right, _proj.bbox_bottom, _hl, _ht, _hr, _hb) > 0) {
		return true;
	}

	// Pequena checagem a frente (ate 6px na direcao do tiro) para nao perder headshots diagonais pela velocidade da bala
	for (var _step = 3; _step <= 6; _step += 3) {
		var _px = _proj.x + lengthdir_x(_step, _proj.direction);
		var _py = _proj.y + lengthdir_y(_step, _proj.direction);
		if (point_in_rectangle(_px, _py, _hl, _ht, _hr, _hb)) {
			return true;
		}
	}
	return false;
};

// Dispara particulas de sangue (ef_blood / ef_blood_head) reaproveitando um unico particle system (sem leak)
spawn_sangue = function(_asset, _px, _py) {
	var _pd = variable_global_exists("max_depth") ? (global.max_depth + 100) : -9900;
	if (!variable_global_exists("ps_blood_fx") || !part_system_exists(global.ps_blood_fx)) {
		global.ps_blood_fx = part_system_create();
		part_system_depth(global.ps_blood_fx, _pd);
	}
	part_particles_burst(global.ps_blood_fx, _px, _py, _asset);
};

// Recebe dano (tiro, faca, chute, granada, etc.)
take_damage = function(_dmg, _from_x, _from_y, _stagger_power = 1, _knockdown = false, _head_pop = false, _hit_x = x, _hit_y = y, _eh_headshot = false, _kb_override = -1) {
	if (state == enemy_state.dead) exit;
	if (state == enemy_state.fall && is_dying) exit;

	var _no_chao_ou_levantando = (state == enemy_state.fall || state == enemy_state.get_up);

	hp -= _dmg;
	hit_flash = 8;
	aggro_timer = 240;

	// Se houver um aliado bem perto (<= 50px), o mais proximo aponta (spot) para alertar o resto
	alertar_mais_proximo_com_spot(damage_alert_radius);

	// Particulas de sangue (ef_blood no corpo, ef_blood_head na cabeca / head pop)
	if (_head_pop) {
		spawn_sangue(ef_blood_head, x, y - 10);
		spawn_sangue(ef_blood_head, x + random_range(-3, 3), y - 12);
	} else if (_eh_headshot) {
		spawn_sangue(ef_blood_head, _hit_x, _hit_y);
	} else {
		spawn_sangue(ef_blood, _hit_x, _hit_y);
	}

	// Se estiver em pe, aplica empurrao e vira pro atacante; caido/levantando nao gira nem trava animacao
	if (!_no_chao_ou_levantando) {
		var _kb_dir = point_direction(_from_x, _from_y, x, y);
		var _kb_force = (_kb_override >= 0) ? _kb_override : (_knockdown ? 4.5 : 2.0);
		kb_x = lengthdir_x(_kb_force, _kb_dir);
		kb_y = lengthdir_y(_kb_force, _kb_dir);
		update_facing(point_direction(x, y, _from_x, _from_y));
	}

	audio_escolher(sfx_hit_list, 0.85, 0.92, 1.08);
	shake(_knockdown ? 6 : 4);

	// Morte
	if (hp <= 0) {
		hp = 0;
		is_dying = true;
		has_spotted = true;

		if (_head_pop) {
			head_exploded = true;
			head_spurt_done = false;
			// Sem cabeca: corta qualquer fala atual em vez de gritar "Lord Saddler"
			if (voice_sound_id != -1 && audio_is_playing(voice_sound_id)) {
				audio_stop_sound(voice_sound_id);
			}
			var _anim_morte = (spr.headshot[facing] != noone) ? "headshot" : "fall";
			set_state(enemy_state.fall, _anim_morte);
			exit;
		}

		tocar_voz(sfx_death_voice_list, 0.95, true, 260);
		if (state == enemy_state.fall) {
			// Ja estava deitado no chao: morre direto sem reiniciar a animacao de queda
			state = enemy_state.dead;
			image_index = image_number - 1;
			image_speed = 0;
			spawn_drop();
		} else {
			set_state(enemy_state.fall, "fall");
		}
		exit;
	}

	// Grunhido de dor ao levar tiro/golpe (somente perto do player, sem cortar sfx_impact)
	if (random(1) < 0.55) {
		tocar_voz(sfx_hit_voice_list, 0.85, false, 100, 200, false);
	}

	// Se ja estava caido ou levantando, sofre o dano sem interromper nem reiniciar a animacao
	if (_no_chao_ou_levantando) {
		exit;
	}

	// Derrubado vivo (ex: shotgun de perto ou chute do Leon)
	if (_knockdown) {
		is_dying = false;
		has_spotted = true;
		stagger_meter = 0;
		down_timer = down_duration;
		set_state(enemy_state.fall, "fall");
		exit;
	}

	// Acumula stagger (ex: 2 tiros entra em cambaleando -> janela pro chute)
	hit_from_combat = (has_spotted || state == enemy_state.chase || state == enemy_state.walk_chase || state == enemy_state.attack || state == enemy_state.attack_pause || state == enemy_state.ranged);
	has_spotted = true;
	stagger_meter += _stagger_power;

	if (stagger_meter >= stagger_threshold) {
		stagger_meter = 0;
		stagger_timer = stagger_duration;
		set_state(enemy_state.stagger, "stagger");
	} else {
		var _hit_key = hit_from_combat ? "chase_hit" : "idle_hit";
		set_state(enemy_state.hit, _hit_key);
	}
};
