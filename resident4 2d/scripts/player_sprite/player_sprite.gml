function player_sprite(){
	
	// Estados de acao travada (kick, hit, death, reload) mantem a direcao fixa durante a animacao
	if (state == player_state.aim || (state == player_state.knife_aim && !knife_guardando)) {
		dir_mouse()
	} else if (state == player_state.knife) {
		if (image_index <= 3) dir_mouse()
	} else if (state == player_state.idle
	|| state == player_state.walk
	|| state == player_state.run
	|| state == player_state.danger_idle
	|| state == player_state.danger_walk
	|| state == player_state.danger_run) {
		image_speed = (state == player_state.danger_run) ? 1.3 : ((state == player_state.danger_walk) ? 0.85 : 1)
		dir_movimento()
	}
	
	if (dir[1] == 0) image_xscale = 1
	if (dir[1] == 1) image_xscale = -1
	
	// Protege contra armas futuras cujo indice ainda nao tem sprites no array
	var _wpn = clamp(global.equiped, 0, array_length(sprites[state]) - 1)
	sprite_index = sprites[state][_wpn][dir[0]]
	
}

function dir_movimento(){
	// Usa a direcao do input do player (evita tremer/trocar de direcao deslizando em cercas diagonais)
	var _mx = key_right - key_left;
	var _my = key_down  - key_up;
	if (_mx == 0 && _my == 0) {
		_mx = sign(hsp);
		_my = sign(vsp);
	}
	if (_mx == 0 && _my == 0) exit;

	if (_mx == 0) {
		dir[1] = 0;
		if (_my < 0) dir[0] = 4;
		else if (_my > 0) dir[0] = 0;
	} else {
		if (_mx > 0) dir[1] = 0;
		else dir[1] = 1;

		if (_my > 0) dir[0] = 1;
		else if (_my < 0) dir[0] = 3;
		else dir[0] = 2;
	}
}

function dir_angulo(_ang){
	
	_ang = (_ang mod 360 + 360) mod 360
	
	if (_ang >= 20 && _ang <= 70) {
		dir[1] = 0
		dir[0] = 3
	} else if (_ang >= 70 && _ang <= 110) {
		dir[1] = 0
		dir[0] = 4
	} else if (_ang >= 110 && _ang <= 160) {
		dir[1] = 1
		dir[0] = 3
	} else if (_ang >= 160 && _ang <= 200) {
		dir[1] = 1
		dir[0] = 2
	} else if (_ang >= 200 && _ang <= 250) {
		dir[1] = 1
		dir[0] = 1
	} else if (_ang >= 250 && _ang <= 290) {
		dir[1] = 0
		dir[0] = 0
	} else if (_ang >= 290 && _ang <= 340) {
		dir[1] = 0
		dir[0] = 1
	} else {
		dir[1] = 0
		dir[0] = 2
	}

}

function dir_mouse(){
	
	var _wpn = clamp(global.equiped, 0, array_length(sprites[state]) - 1)
	
	if (state == player_state.aim) {
		if (!array_contains(sprites[player_state.aim][_wpn], sprite_index)) {
			image_index = 0
			image_speed = 1
		}
		if (!can_shoot) {
			// Segura antes do ultimo frame enquanto ainda estiver no cooldown do tiro
			if (image_index >= 1.99) image_index = 1.99
		} else {
			image_speed = 1
			if (image_index >= 2) image_index = 2
		}
	}
	if (state == player_state.knife && !array_contains(sprites[player_state.knife][_wpn], sprite_index)) {
		image_index = 0
		image_speed = knife_anim_speed
	}
	
	if (instance_exists(obj_cursor)) {
		dir_angulo(point_direction(x, y, obj_cursor.x, obj_cursor.y))
	}
	
}
