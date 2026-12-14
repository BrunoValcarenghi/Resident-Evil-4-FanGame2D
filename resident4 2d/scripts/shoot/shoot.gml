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
		var _base_dir = point_direction(x, y, mouse_x, mouse_y);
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
			with (instance_create_layer(x, y, "shoot", obj_shoot)) {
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
				
				with (instance_create_layer(x, y, "shoot", obj_shoot)) {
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
			with (instance_create_layer(x, y, "shoot", obj_shoot)) {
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
