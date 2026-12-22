global.pausa = false;
trava = false;
depth = -y;

//attributes
//atributos
if (!variable_global_exists("hp_limit")) global.hp_limit = 2400;
if (!variable_global_exists("hp_max"))   global.hp_max = 1200;
if (!variable_global_exists("hp"))       global.hp = global.hp_max;
if (!variable_global_exists("ptas"))         global.ptas = 0;
if (!variable_global_exists("equiped"))      global.equiped = 0;
if (!variable_global_exists("equiped_slot")) global.equiped_slot = [0, 0];
can_shoot = true;
shoot_time = 20;
aim_sway_timer = 0; // Tremor organico da mira (RE4 classico)
aim_sway_angle = 0; // Desvio atual em graus aplicado ao laser e ao tiro
invencible = false;
invencible_time = round(0.7 * game_get_speed(gamespeed_fps)); // 0.7s de invencibilidade apos o fim da animacao de hit

//spd
wlk = .8;
run = 1.3;
spd = wlk
hsp = 0
vsp = 0

// Colisao fisica entre entidades (player <-> inimigos)
col_radius = 7;
push_mass  = 1.0;
vel_x      = 0;
vel_y      = 0;

//directions:
//primeiro digito
// 0 = down
// 1 = down-side
// 2 = side
// 3 = top-side
// 4 = top
//segundo digito
// 0 = image_xscale = 1
// 1 = image_xscale = -1
dir = [0, 0]

//states (mesmos indices do array sprites abaixo!)
enum player_state {
	idle,        // 0
	walk,        // 1
	aim,         // 2
	knife,       // 3
	run,         // 4
	reload,      // 5
	kick,        // 6
	hit,         // 7
	death,       // 8
	danger_idle, // 9
	danger_walk, // 10
	danger_run,  // 11
	knife_aim    // 12
}

// Configuracao da facada (precisa estar mirando com a faca; dano RE4 classico = 1.0 firepower = 150 HP)
knife_damage     = 150;
knife_range      = 34;  // Alcance leve na frente do Leon
knife_half_angle = 58;  // Arco horizontal amplo (~116 graus) para acertar varios inimigos
knife_hit_start  = 4;
knife_hit_end    = 7;
knife_anim_speed = 1.6;
knife_hit_list   = [];
knife_dir        = 0;
knife_stagger	 = .5;
knife_guardando  = false; // true quando solta a mira da faca e executa os 2 ultimos frames (transicao pra arma)

// Configuracao do chute giratorio (RE4 Roundhouse Kick - 300 dmg = 2.0 firepower)
kick_damage      = 300;
kick_aoe_range   = 24;   // Apenas o alvo e inimigos BEM proximos levam o chute (knockdown)
kick_hit_range   = 52;   // Inimigos perto (mas nao tao perto) so levam animacao de hit (sem chute/queda)
kick_knockback   = 18.0; // Empurrao bem longo (~90px se nao bater em parede nem em outro Ganado)
kick_hit_frame   = 10;   // Frame exato em que a perna estende no sprite (21 frames)
kick_anim_speed  = 1.6;
kick_hit_done    = false;
kick_target      = noone;

// Configuracao de reload (velocidade ajustada dinamicamente para durar o reload_speed exato da arma!)
reload_anim_speed = 1;
reload_weapon     = noone;
reload_sound_id   = -1;

// Listas de variacoes de audio do Leon
sfx_step_list   = [sfx_leon_step_1, sfx_leon_step_2, sfx_leon_step_3];
sfx_damage_list = [sfx_leon_damage_1, sfx_leon_damage_2, sfx_leon_damage_3, sfx_leon_damage_4, sfx_leon_damage_5];
sfx_kick_list   = [sfx_leon_kick_1, sfx_leon_kick_2, sfx_leon_kick_3];
step_sfx_timer  = 0;

// Busca inimigo proximo pronto para chute (mostrar_chute == true)
buscar_alvo_chute = function() {
	var _melhor = noone;
	var _menor_dist = 99999;
	with (obj_enemy) {
		if (mostrar_chute) {
			var _d = point_distance(x, y, other.x, other.y);
			if (_d < _menor_dist) {
				_menor_dist = _d;
				_melhor = id;
			}
		}
	}
	return _melhor;
};

// Inicia o chute giratorio no inimigo em stagger
iniciar_chute = function(_alvo) {
	state = player_state.kick;
	kick_target = _alvo;
	kick_hit_done = false;
	hsp = 0;
	vsp = 0;
	image_index = 0;
	image_speed = kick_anim_speed;
	invencible = true; // i-frames durante o chute igual no RE4
	dir_angulo(point_direction(x, y, _alvo.x, _alvo.y));
	key_interactive = false; // evita pegar drop no chao no mesmo aperto de E
	audio_escolher(sfx_kick_list, 1.0, 0.97, 1.03, "voice");
};

// Executa o estado de chute giratorio
estado_chute = function() {
	image_speed = kick_anim_speed;

	// Pequeno avanco no impulso antes do impacto
	if (image_index >= 5 && image_index < kick_hit_frame && instance_exists(kick_target)) {
		var _ang = point_direction(x, y, kick_target.x, kick_target.y);
		var _step_x = lengthdir_x(0.6, _ang);
		var _step_y = lengthdir_y(0.6, _ang);
		if (!place_meeting(x + _step_x, y, obj_col)) x += _step_x;
		if (!place_meeting(x, y + _step_y, obj_col)) y += _step_y;
	}

	// Frame de impacto:
	// - Alvo principal + inimigos BEM proximos (<= kick_aoe_range): levam chute completo (knockdown + empurrao longo)
	// - Inimigos perto, mas nao tao perto (<= kick_hit_range): so levam animacao de hit + recuo leve (sem chute)
	if (!kick_hit_done && image_index >= kick_hit_frame) {
		kick_hit_done = true;
		var _px = x;
		var _py = y;
		var _dmg = kick_damage;
		var _aoe = kick_aoe_range;
		var _hit_r = kick_hit_range;
		var _kb  = kick_knockback;
		var _alvo = kick_target;
		var _alvo_x = instance_exists(_alvo) ? _alvo.x : _px;
		var _alvo_y = instance_exists(_alvo) ? _alvo.y : _py;
		var _acertou = false;

		with (obj_enemy) {
			if (state != enemy_state.dead) {
				var _d_player = point_distance(x, y, _px, _py);
				var _d_alvo   = point_distance(x, y, _alvo_x, _alvo_y);
				if (id == _alvo || _d_player <= _aoe || _d_alvo <= 20) {
					take_damage(_dmg, _px, _py, 0, true, false, x, y, false, _kb); // chute direto + knockback bem longo
					_acertou = true;
				} else if (_d_player <= _hit_r && state != enemy_state.fall && state != enemy_state.get_up) {
					// Perto mas fora do chute direto: so animacao de hit e leve recuo, sem cair
					var _kb_dir = point_direction(_px, _py, x, y);
					kb_x = lengthdir_x(2.8, _kb_dir);
					kb_y = lengthdir_y(2.8, _kb_dir);
					update_facing(point_direction(x, y, _px, _py));
					hit_flash = 6;
					aggro_timer = 240;
					set_state(enemy_state.hit, "hit");
				}
			}
		}

		if (_acertou) {
			audio_tocar(sfx_impact, "sfx", 1.0, false, 1, 1, 12);
			shake(8);
		}
	}

	// Fim da animacao de chute (protegido contra wrap quando image_speed > 1)
	if (image_index + image_speed * (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps)) >= image_number) {
		image_speed = 1;
		kick_target = noone;
		if (alarm[1] <= 0) invencible = false;
		state = player_state.idle;
		image_index = 0;
	}
};

// Executa reacao de dano (state = hit)
estado_hit = function() {
	image_speed = 1.2;
	if (image_index + image_speed * (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps)) >= image_number) {
		image_speed = 1;
		state = player_state.idle;
		image_index = 0;
		alarm[1] = invencible_time; // inicia os 0.7s extras para conseguir se afastar
	}
};

// Tenta iniciar a recarga da arma equipada (retorna true se iniciou)
tentar_recarregar = function() {
	var _weapon = get_equipped_weapon();
	if (_weapon == noone || _weapon.type != "weapon") return false;
	if (variable_struct_exists(_weapon, "infinite_ammo") && _weapon.infinite_ammo) return false;
	if (!variable_struct_exists(_weapon, "ammo")) return false;
	
	var _cap = get_weapon_stat(_weapon, 3);
	if (_cap <= 0) _cap = _weapon.capacity;
	
	if (_weapon.ammo >= _cap) return false; // pente ja esta cheio
	if (!tem_municao_reserva(_weapon)) return false; // sem municao reserva na maleta
	
	// Calcula image_speed exato para a animacao durar exatamente reload_speed segundos
	var _wpn_idx = clamp(global.equiped, 0, array_length(sprites[player_state.reload]) - 1);
	var _spr_reload = sprites[player_state.reload][_wpn_idx][dir[0]];
	var _num_frames = max(1, sprite_get_number(_spr_reload));
	var _spr_fps    = max(1, sprite_get_speed(_spr_reload));
	var _reload_sec = get_weapon_stat(_weapon, 2);
	if (_reload_sec <= 0) _reload_sec = 1.0;
	
	reload_anim_speed = (_num_frames / _spr_fps) / _reload_sec;
	reload_weapon     = _weapon;
	
	// Toca o som de recarga da arma equipada
	var _snd_reload = variable_struct_exists(_weapon, "sfx_reload") ? _weapon.sfx_reload : sfx_handgun_reload;
	reload_sound_id = audio_tocar(_snd_reload, "sfx", 1.0, false, 1, 1, 10);
	
	state = player_state.reload;
	hsp = 0;
	vsp = 0;
	image_index = 0;
	image_speed = reload_anim_speed;
	return true;
};

// Executa o estado de reload (Leon fica parado igual no RE4 original; termina carregando o pente)
estado_reload = function() {
	image_speed = reload_anim_speed;
	
	var _step_inc = image_speed * (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps));
	if (image_index + _step_inc >= image_number) {
		if (reload_weapon != noone) {
			consumir_municao_para_recarga(reload_weapon);
		}
		reload_weapon = noone;
		reload_sound_id = -1;
		image_speed = 1;
		image_index = 0;
		state = key_aim ? player_state.aim : player_state.idle;
	}
};

// Executa o estado de mira com a faca (trava no frame 3 = index 2; solta -> executa os 2 ultimos frames)
estado_knife_aim = function() {
	if (!knife_guardando) {
		// Soltou a mira da faca: toca os 2 ultimos frames pra voltar pra arma
		if (!key_knife_aim) {
			knife_guardando = true;
			image_index = max(0, image_number - 2);
			image_speed = 1;
			exit;
		}

		// Segura no frame 3 (image_index == 2) enquanto mira com a faca
		if (image_index >= 2) {
			image_index = 2;
			image_speed = 0;
		} else {
			image_speed = 1;
		}

		// Facada (Espaco ou clique esquerdo enquanto mira com a faca)
		if (key_melee || mouse_check_button_pressed(mb_left)) {
			state = player_state.knife;
			image_index = 3; // ja pula direto pro golpe sem re-sacar a faca
			image_speed = knife_anim_speed;
			knife_hit_list = [];
			knife_dir = point_direction(x, y, mouse_x, mouse_y);
			dir_angulo(knife_dir);
			audio_escolher([sfx_knife_slash_1, sfx_knife_slash_2], 0.85, 0.94, 1.06);
		}
	} else {
		// Executa os 2 ultimos frames para transicionar de volta da faca para a arma
		image_speed = 1;
		var _step_inc = image_speed * (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps));
		if (image_index + _step_inc >= image_number) {
			knife_guardando = false;
			image_speed = 1;
			image_index = 0;
			if (key_knife_aim) {
				state = player_state.knife_aim;
			} else if (key_aim) {
				state = player_state.aim;
			} else {
				state = (global.hp <= 400) ? player_state.danger_idle : player_state.idle;
			}
		}
	}
};

controle_status = function(){
	
	// Chute giratorio (E perto de inimigo em stagger)
	if (key_interactive) {
		var _alvo_chute = buscar_alvo_chute();
		if (_alvo_chute != noone) {
			iniciar_chute(_alvo_chute);
			exit;
		}
	}
	
	// Recarregar (R)
	if (key_reload) {
		if (tentar_recarregar()) exit;
	}
	
	var _em_perigo = (global.hp <= 400); // Estado critico RE4 classico (abaixo de ~1.66 barras)
	
	// Mira da faca (Shift - estilo RE4 classico), aim da arma, run/walk/idle
	if (key_knife_aim) {
		if (state != player_state.knife_aim) {
			state = player_state.knife_aim;
			knife_guardando = false;
			image_index = 0;
			image_speed = 1;
		}
	} else if (key_aim) {
		state = player_state.aim;
	} else if (hsp != 0 || vsp != 0) {
		if (key_sprint) state = _em_perigo ? player_state.danger_run : player_state.run;
		else state = _em_perigo ? player_state.danger_walk : player_state.walk;
	} else {
		state = _em_perigo ? player_state.danger_idle : player_state.idle;
	}

}

state = player_state.idle

sprites = [

	// 0 - idle
	[	
		//pistol
		[
			spr_player_pistol_idle_d, 
			spr_player_pistol_idle_sd, 
			spr_player_pistol_idle_s, 
			spr_player_pistol_idle_st, 
			spr_player_pistol_idle_t
		],
		//shotgun
		[
			spr_player_shotgun_idle_d, 
			spr_player_shotgun_idle_sd, 
			spr_player_shotgun_idle_s, 
			spr_player_shotgun_idle_st, 
			spr_player_shotgun_idle_t
		],
	],
	// 1 - walk
	[	
		//pistol
		[
			spr_player_pistol_walk_d, 
			spr_player_pistol_walk_sd, 
			spr_player_pistol_walk_s, 
			spr_player_pistol_walk_st, 
			spr_player_pistol_walk_t
		],
		//shotgun
		[
			spr_player_shotgun_walk_d, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_s, 
			spr_player_shotgun_walk_st, 
			spr_player_shotgun_walk_t
		],	
	],
	// 2 - aim
	[
		//pistol
		[
			spr_player_pistol_aim_d, 
			spr_player_pistol_aim_sd, 
			spr_player_pistol_aim_s, 
			spr_player_pistol_aim_st, 
			spr_player_pistol_aim_t
		],
		//shotgun
		[
			spr_player_shotgun_aim_d, 
			spr_player_shotgun_aim_sd, 
			spr_player_shotgun_aim_s, 
			spr_player_shotgun_aim_st, 
			spr_player_shotgun_aim_t
		],	
	],
	// 3 - knife
	[
		//pistol
		[
			spr_player_pistol_knife_d, 
			spr_player_pistol_knife_sd, 
			spr_player_pistol_knife_s, 
			spr_player_pistol_knife_st, 
			spr_player_pistol_knife_t
		],
		//shotgun
		[
			spr_player_shotgun_knife_d, 
			spr_player_shotgun_knife_sd, 
			spr_player_shotgun_knife_s, 
			spr_player_shotgun_knife_st, 
			spr_player_shotgun_knife_t
		],	
	],
	// 4 - run
	[
		//pistol
		[
			spr_player_pistol_run_d, 
			spr_player_pistol_run_sd, 
			spr_player_pistol_run_s, 
			spr_player_pistol_run_st, 
			spr_player_pistol_run_t
		],
		//shotgun
		[
			spr_player_shotgun_run_d, 
			spr_player_shotgun_run_sd, 
			spr_player_shotgun_run_s, 
			spr_player_shotgun_run_st, 
			spr_player_shotgun_run_t
		],
	],
	// 5 - reload
	[
		//pistol
		[
			spr_player_pistol_reload_d, 
			spr_player_pistol_reload_sd, 
			spr_player_pistol_reload_s, 
			spr_player_pistol_reload_st, 
			spr_player_pistol_reload_t
		],
		//shotgun
		[
			spr_player_shotgun_reload_d, 
			spr_player_shotgun_reload_sd, 
			spr_player_shotgun_reload_s, 
			spr_player_shotgun_reload_st, 
			spr_player_shotgun_reload_t
		],
	],
	// 6 - kick
	[
		//pistol
		[
			spr_player_pistol_kick_d, 
			spr_player_pistol_kick_sd, 
			spr_player_pistol_kick_s, 
			spr_player_pistol_kick_st, 
			spr_player_pistol_kick_t
		],
		//shotgun
		[
			spr_player_shotgun_kick_d, 
			spr_player_shotgun_kick_sd, 
			spr_player_shotgun_kick_s, 
			spr_player_shotgun_kick_st, 
			spr_player_shotgun_kick_t
		],
	],
	// 7 - hit
	[
		//pistol
		[
			spr_player_pistol_hit_d, 
			spr_player_pistol_hit_sd, 
			spr_player_pistol_hit_s, 
			spr_player_pistol_hit_st, 
			spr_player_pistol_hit_t
		],
		//shotgun
		[
			spr_player_shotgun_hit_d, 
			spr_player_shotgun_hit_sd, 
			spr_player_shotgun_hit_s, 
			spr_player_shotgun_hit_st, 
			spr_player_shotgun_hit_t
		],
	],
	// 8 - death
	[
		//pistol
		[
			spr_player_pistol_death_d, 
			spr_player_pistol_death_sd, 
			spr_player_pistol_death_s, 
			spr_player_pistol_death_st, 
			spr_player_pistol_death_t
		],
		//shotgun
		[
			spr_player_shotgun_death_d, 
			spr_player_shotgun_death_sd, 
			spr_player_shotgun_death_s, 
			spr_player_shotgun_death_st, 
			spr_player_shotgun_death_t
		],
	],
	// 9 - danger_idle
	[
		//pistol
		[
			spr_player_pistol_danger_idle_d, 
			spr_player_pistol_danger_idle_sd, 
			spr_player_pistol_danger_idle_s, 
			spr_player_pistol_danger_idle_st, 
			spr_player_pistol_danger_idle_t
		],
		//shotgun
		[
			spr_player_shotgun_danger_idle_d, 
			spr_player_shotgun_danger_idle_sd, 
			spr_player_shotgun_danger_idle_s, 
			spr_player_shotgun_danger_idle_st, 
			spr_player_shotgun_danger_idle_t
		],
	],
	// 10 - danger_walk
	[
		//pistol
		[
			spr_player_pistol_danger_walk_d, 
			spr_player_pistol_danger_walk_sd, 
			spr_player_pistol_danger_walk_s, 
			spr_player_pistol_danger_walk_st, 
			spr_player_pistol_danger_walk_t
		],
		//shotgun
		[
			spr_player_shotgun_danger_walk_d, 
			spr_player_shotgun_danger_walk_sd, 
			spr_player_shotgun_danger_walk_s, 
			spr_player_shotgun_danger_walk_st, 
			spr_player_shotgun_danger_walk_t
		],
	],
	// 11 - danger_run (usa os mesmos sprites do danger_walk)
	[
		//pistol
		[
			spr_player_pistol_danger_walk_d, 
			spr_player_pistol_danger_walk_sd, 
			spr_player_pistol_danger_walk_s, 
			spr_player_pistol_danger_walk_st, 
			spr_player_pistol_danger_walk_t
		],
		//shotgun
		[
			spr_player_shotgun_danger_walk_d, 
			spr_player_shotgun_danger_walk_sd, 
			spr_player_shotgun_danger_walk_s, 
			spr_player_shotgun_danger_walk_st, 
			spr_player_shotgun_danger_walk_t
		],
	],
	// 12 - knife_aim (usa os mesmos sprites da faca, travando no frame 3 e soltando nos 2 ultimos frames)
	[
		//pistol
		[
			spr_player_pistol_knife_d, 
			spr_player_pistol_knife_sd, 
			spr_player_pistol_knife_s, 
			spr_player_pistol_knife_st, 
			spr_player_pistol_knife_t
		],
		//shotgun
		[
			spr_player_shotgun_knife_d, 
			spr_player_shotgun_knife_sd, 
			spr_player_shotgun_knife_s, 
			spr_player_shotgun_knife_st, 
			spr_player_shotgun_knife_t
		],
	],
	
]
