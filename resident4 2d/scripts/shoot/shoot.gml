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
				
				audio_play_sound(sfx_erro, 10, 0);
				can_shoot = false;
				alarm[0] = 15;
				exit;
			}
			_weapon.ammo -= 1;
		}
		
		// Som de tiro da arma equipada (com leve variacao natural de pitch, sem cortar tiros seguidos)
		var _snd_shoot = variable_struct_exists(_weapon, "sfx_shoot") ? _weapon.sfx_shoot : sfx_handgun_shoot;
		var _snd_id = audio_play_sound(_snd_shoot, 10, false, global.volume);
		audio_sound_pitch(_snd_id, random_range(0.95, 1.05));
		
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
		
		with instance_create_layer(x, y, "shoot", obj_shoot){
			direction       = point_direction(x, y, mouse_x, mouse_y)
			image_angle     = direction
			speed           = 6
			dmg             = _dmg
			weapon_category = _cat
			no_dropoff      = _no_dropoff
			pierce_left     = _pierce
			hit_list        = []
			origin_x        = _ox
			origin_y        = _oy
		}
		
	}
	
}
