function shoot(){
	
	if key_shoot and can_shoot{
		
		var _weapon = get_equipped_weapon();
		if (_weapon == noone || _weapon.type != "weapon") exit;
		
		// Confere municao no pente (a menos que seja infinita)
		var _inf = variable_struct_exists(_weapon, "infinite_ammo") && _weapon.infinite_ammo;
		if (!_inf && variable_struct_exists(_weapon, "ammo")) {
			if (_weapon.ammo <= 0) {
				// Tenta recarregar automaticamente ao tentar atirar com 0 balas
				if (tentar_recarregar()) exit;
				
				audio_tocar(sfx_erro, "sfx", 1.0);
				can_shoot = false;
				alarm[0] = 15;
				exit;
			}
			_weapon.ammo -= 1;
		}
		
		// Som de tiro da arma equipada (com leve variacao natural de pitch, sem cortar tiros seguidos)
		var _snd_shoot = variable_struct_exists(_weapon, "sfx_shoot") ? _weapon.sfx_shoot : sfx_handgun_shoot;
		audio_tocar(_snd_shoot, "sfx", 1.0, false, 0.95, 1.05, 10);
		
		// Barulho do disparo alerta inimigos proximos (raio varia por categoria de arma)
		var _cat_som = variable_struct_exists(_weapon, "category") ? _weapon.category : "handgun";
		emitir_som_tiro(x, y, _cat_som);
		
		// Cadencia de tiro real baseada no Firing Speed (em segundos) da arma equipada
		var _fire_spd = get_weapon_stat(_weapon, 1);
		var _game_fps = game_get_speed(gamespeed_fps);
		var _cooldown = (_fire_spd > 0) ? max(4, round(_fire_spd * _game_fps)) : shoot_time;
		can_shoot = false;
		alarm[0] = _cooldown;
		
		// Pos-tiro: volta pro frame 1 e ajusta image_speed para chegar no frame 2 exatamente quando puder atirar de novo
		image_index = 1;
		var _spr_fps = max(1, sprite_get_speed(sprite_index));
		image_speed = _game_fps / (_spr_fps * _cooldown);
		
		// Dano real RE4 (Firepower x 150) e propriedades da arma passadas para o projetil
		var _dmg = max(1, round(get_weapon_stat(_weapon, 0) * 150));
		var _cat = variable_struct_exists(_weapon, "category") ? _weapon.category : "handgun";
		var _no_dropoff = (variable_struct_exists(_weapon, "exclusive_active")
			&& _weapon.exclusive_active
			&& is_struct(_weapon.exclusive)
			&& variable_struct_exists(_weapon.exclusive, "no_dropoff")
			&& _weapon.exclusive.no_dropoff);
		
		var _pierce = 1;
		if (variable_struct_exists(_weapon, "pierce_count")) _pierce = _weapon.pierce_count;
		if (variable_struct_exists(_weapon, "exclusive_active")
		&& _weapon.exclusive_active
		&& is_struct(_weapon.exclusive)
		&& variable_struct_exists(_weapon.exclusive, "pierce_count")) {
			_pierce = _weapon.exclusive.pierce_count;
		}
		
		var _ox = x;
		var _oy = y;
		var _sway = variable_instance_exists(id, "aim_sway_angle") ? aim_sway_angle : 0;
		var _base_dir = point_direction(x, y, mouse_x, mouse_y) + _sway;
		var _crit_chance = variable_struct_exists(_weapon, "head_crit_chance") ? _weapon.head_crit_chance : 0.05;
		if (variable_struct_exists(_weapon, "exclusive_active")
		&& _weapon.exclusive_active
		&& is_struct(_weapon.exclusive)
		&& variable_struct_exists(_weapon.exclusive, "crit_mult")) {
			_crit_chance = clamp(_crit_chance * _weapon.exclusive.crit_mult, 0, 0.95);
		}
		
		if (_cat == "shotgun") {
			// Perfil da escopeta (Shotgun / Riot Gun / Striker) com dano unico por disparo (hit_list compartilhada)
			var _spread      = variable_struct_exists(_weapon, "shotgun_spread")      ? _weapon.shotgun_spread      : 18;
			var _pellets     = variable_struct_exists(_weapon, "shotgun_pellets")     ? _weapon.shotgun_pellets     : 6;
			var _close_range = variable_struct_exists(_weapon, "shotgun_close_range") ? _weapon.shotgun_close_range : 95;
			var _far_ratio   = variable_struct_exists(_weapon, "shotgun_far_ratio")   ? _weapon.shotgun_far_ratio   : 0.75;
			var _shot_hits      = [];
			var _shot_head_hits = [];
			
			// 1) Projetil central principal (spr_shoot normal, mais rapido para priorizar o acerto central/cabeca)
			var _layer_shoot = layer_exists("shoot") ? "shoot" : layer;
			with (instance_create_layer(x, y, _layer_shoot, obj_shoot)) {
				direction           = _base_dir;
				image_angle         = direction;
				speed               = 7.0;
				dmg                 = _dmg;
				dmg_mult            = 1.0;
				weapon_category     = _cat;
				no_dropoff          = _no_dropoff;
				shotgun_close_range = _close_range;
				shotgun_far_ratio   = _far_ratio;
				head_crit_chance    = _crit_chance;
				pierce_left         = _pierce;
				hit_list            = _shot_hits;
				head_hit_list       = _shot_head_hits;
				is_pellet           = false;
				origin_x            = _ox;
				origin_y            = _oy;
			}
			
			// 2) Projeteis menores de dispersao (spr_blank com mesma cor #49343d do spr_shoot) cobrindo o cone lateral
			for (var _p = 0; _p < _pellets; _p++) {
				var _t = (_pellets > 1) ? ((_p / (_pellets - 1)) * 2 - 1) : 0; // -1 .. +1
				// Evita sobrepor exatamente o centro (0)
				if (abs(_t) < 0.12) _t = (_p mod 2 == 0) ? 0.25 : -0.25;
				var _ang_off = (_t * _spread) + random_range(-_spread * 0.12, _spread * 0.12);
				var _edge_factor = clamp(1 - abs(_t) * 0.22, 0.75, 0.95); // Lateral da um pouco menos de dano que o centro
				
				with (instance_create_layer(x, y, _layer_shoot, obj_shoot)) {
					sprite_index        = spr_blank;
					image_blend         = #49343d; // Mesma cor do spr_shoot
					image_xscale        = 0.20;    // ~3px (menor que o 5x3 do spr_shoot)
					image_yscale        = 0.13;    // ~2px
					direction           = _base_dir + _ang_off;
					image_angle         = direction;
					speed               = random_range(5.4, 6.0);
					dmg                 = _dmg;
					dmg_mult            = _edge_factor;
					weapon_category     = _cat;
					no_dropoff          = _no_dropoff;
					shotgun_close_range = _close_range;
					shotgun_far_ratio   = _far_ratio;
					head_crit_chance    = _crit_chance;
					pierce_left         = 1;
					hit_list            = _shot_hits;      // Compartilhada: dano unico por disparo
					head_hit_list       = _shot_head_hits; // Permite upgrade para headshot se o tiro central chegar logo apos um pellet
					is_pellet           = true;
					origin_x            = _ox;
					origin_y            = _oy;
				}
			}
		} else {
			var _layer_shoot = layer_exists("shoot") ? "shoot" : layer;
			with (instance_create_layer(x, y, _layer_shoot, obj_shoot)) {
				direction        = _base_dir;
				image_angle      = direction;
				speed            = 6;
				dmg              = _dmg;
				dmg_mult         = 1.0;
				weapon_category  = _cat;
				no_dropoff       = _no_dropoff;
				head_crit_chance = _crit_chance;
				pierce_left      = _pierce;
				hit_list         = [];
				is_pellet        = false;
				origin_x         = _ox;
				origin_y         = _oy;
			}
		}
		
	}
	
}

// Alerta inimigos em idle/walk que estiverem dentro do raio de audicao do disparo
function emitir_som_tiro(_ox, _oy, _categoria = "handgun"){
	var _raio = 280; // Pistola / SMG (um pouco maior que detect_range=250)
	switch (_categoria) {
		case "shotgun":
		case "magnum":
		case "special":
			_raio = 380; // Armas pesadas fazem bem mais barulho
			break;
		case "rifle":
			_raio = 320; // Alerta quem estiver perto do Leon, mas nao inimigos longe no mapa
			break;
	}

	with (obj_enemy) {
		if (state == enemy_state.idle || state == enemy_state.walk) {
			var _mult = variable_instance_exists(id, "hearing_mult") ? hearing_mult : 1.0;
			if (point_distance(x, y, _ox, _oy) <= _raio * _mult) {
				has_spotted = true;
				aggro_timer = 240; // ~4s perseguindo para se aproximar mesmo alem de lose_range
				update_facing(point_direction(x, y, _ox, _oy));
				set_state(enemy_state.chase, "chase");
			}
		}
	}
}

// Mira a laser estilo RE4 (apenas nas armas com has_laser = true):
// sai da pistola com alpha 0 -> 0.7 na ponta, com tremor organico e ponteira redonda (spr_blood)
function draw_mira_laser(){
	if (!instance_exists(obj_player)) exit;
	if (variable_global_exists("pausa") && global.pausa) exit;
	if (obj_player.state != player_state.aim) exit;

	var _weapon = get_equipped_weapon();
	if (_weapon == noone || _weapon.type != "weapon") exit;
	if (!variable_struct_exists(_weapon, "has_laser") || !_weapon.has_laser) exit;

	var _sway     = variable_instance_exists(obj_player, "aim_sway_angle") ? obj_player.aim_sway_angle : 0;
	var _ang      = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y) + _sway;
	var _dist_raw = point_distance(obj_player.x, obj_player.y, mouse_x, mouse_y);
	var _offset   = min(8, _dist_raw);
	var _start_x  = obj_player.x + lengthdir_x(_offset, _ang);
	var _start_y  = obj_player.y + lengthdir_y(_offset, _ang);
	var _max_dist = max(0, _dist_raw - _offset); // Acompanha distancia do mouse com o tremor (ou para antes se bater)
	var _step     = 3;
	var _entrar   = 6;

	var _hit_x = _start_x + lengthdir_x(_max_dist, _ang);
	var _hit_y = _start_y + lengthdir_y(_max_dist, _ang);
	var _dist  = _max_dist;
	var _bateu = false;

	for (var _d = _step; _d < _max_dist; _d += _step) {
		var _tx = _start_x + lengthdir_x(_d, _ang);
		var _ty = _start_y + lengthdir_y(_d, _ang);

		// 1) Parede (obj_col) - ignora obj_col_objeto e filhos (tiro e laser passam por cima de mesas/cercas)
		var _cw = collision_point(_tx, _ty, obj_col, false, true);
		if (_cw != noone && _cw.object_index != obj_col_objeto && !object_is_ancestor(_cw.object_index, obj_col_objeto)) {
			_hit_x = _tx; _hit_y = _ty; _dist = _d; _bateu = true;
			break;
		}

		// 2) Inimigo vivo / de pe (ignora caidos em fall e mortos)
		var _inim = collision_point(_tx, _ty, obj_enemy, false, true);
		if (_inim != noone && _inim.state != enemy_state.dead && _inim.state != enemy_state.fall) {
			_hit_x = _tx; _hit_y = _ty; _dist = _d; _bateu = true;
			break;
		}

		// 3) Corvo
		if (collision_point(_tx, _ty, obj_corvo, false, true) != noone) {
			_hit_x = _tx; _hit_y = _ty; _dist = _d; _bateu = true;
			break;
		}
	}

	// Refina a borda em 1px e entra um pouco no alvo/parede (sem passar do alcance do mouse)
	if (_bateu) {
		for (var _r = 1; _r < _step; _r++) {
			var _rx = _hit_x - lengthdir_x(_r, _ang);
			var _ry = _hit_y - lengthdir_y(_r, _ang);
			var _c_wall = collision_point(_rx, _ry, obj_col, false, true);
			var _val_wall = (_c_wall != noone && _c_wall.object_index != obj_col_objeto && !object_is_ancestor(_c_wall.object_index, obj_col_objeto));
			var _c_inim = collision_point(_rx, _ry, obj_enemy, false, true);
			var _c_corv = collision_point(_rx, _ry, obj_corvo, false, true);
			var _val_inim = (_c_inim != noone && _c_inim.state != enemy_state.dead && _c_inim.state != enemy_state.fall);
			if (!_val_wall && !_val_inim && _c_corv == noone) break;
			_hit_x = _rx;
			_hit_y = _ry;
			_dist  = max(0, _dist - 1);
		}

		var _avanco = min(_entrar, max(0, _max_dist - _dist));
		_hit_x += lengthdir_x(_avanco, _ang);
		_hit_y += lengthdir_y(_avanco, _ang);
		_dist  += _avanco;
	}

	var _cor         = #b76051;
	var _alpha_start = 0.0; // Sai invisivel da pistola
	var _alpha_end   = 0.7; // Chega em 0.7 na ponta
	var _meia_larg   = 0.9; // Linha limpa e firme (~1.8px)

	var _px = -lengthdir_y(_meia_larg, _ang);
	var _py =  lengthdir_x(_meia_larg, _ang);

	if (_dist > 1) {
		draw_primitive_begin(pr_trianglestrip);
		draw_vertex_color(_start_x + _px, _start_y + _py, _cor, _alpha_start);
		draw_vertex_color(_start_x - _px, _start_y - _py, _cor, _alpha_start);
		draw_vertex_color(_hit_x   + _px, _hit_y   + _py, _cor, _alpha_end);
		draw_vertex_color(_hit_x   - _px, _hit_y   - _py, _cor, _alpha_end);
		draw_primitive_end();
	}

	// Ponteira redonda (spr_blood, ja na cor #b76051) no final do laser com alpha 0.7
	draw_sprite_ext(spr_blood, 0, _hit_x, _hit_y, 1, 1, 0, c_white, _alpha_end);
}
