depth = -y

if (global.pausa) {
	if (!variable_instance_exists(id, "pausa_salva") || !pausa_salva) {
		pausa_img_speed = image_speed;
		pausa_salva = true;
	}
	image_speed = 0;
	hsp = 0;
	vsp = 0;
	// Congela alarmes ativos enquanto pausado
	for (var _a = 0; _a <= 2; _a++) {
		if (alarm[_a] > 0) alarm[_a]++;
	}
	exit;
} else if (variable_instance_exists(id, "pausa_salva") && pausa_salva) {
	image_speed = pausa_img_speed;
	pausa_salva = false;
}

get_input()

switch (state) {

	case player_state.idle:
	case player_state.walk:
	case player_state.run:
	case player_state.danger_idle:
	case player_state.danger_walk:
	case player_state.danger_run:
		move_col()
		controle_status()
		break;

	case player_state.aim:
		hsp = 0
		vsp = 0
		controle_status()
		if (state == player_state.aim) shoot()
		break;

	case player_state.knife:
		hsp = 0
		vsp = 0
		facada()
		break;

	case player_state.kick:
		estado_chute()
		break;

	case player_state.reload:
		hsp = 0
		vsp = 0
		estado_reload()
		break;

	case player_state.hit:
		hsp = 0
		vsp = 0
		estado_hit()
		break;

	default:
		move_col()
		controle_status()
		break;

}

// Velocidade real deste frame para o sistema de empurrao entre entidades
vel_x = hsp;
vel_y = vsp;

player_sprite()

// Passos do Leon alternando entre as 3 variacoes de sfx_leon_step
if (state == player_state.walk || state == player_state.run || state == player_state.danger_walk || state == player_state.danger_run) {
	step_sfx_timer--;
	if (step_sfx_timer <= 0) {
		var _vol = (state == player_state.run) ? 0.28 : 0.18;
		audio_escolher(sfx_step_list, _vol, 0.94, 1.06);
		if (state == player_state.run) step_sfx_timer = 18;
		else if (state == player_state.danger_walk) step_sfx_timer = 38;
		else step_sfx_timer = 26;
	}
} else {
	step_sfx_timer = 0;
}

// So abre inventario se nao estiver no meio de uma acao travada (chute/facada/reload/hit)
if (key_inventory && state != player_state.kick && state != player_state.knife && state != player_state.reload && state != player_state.hit) {
	global.room_anterior = room
	room_goto(rm_inventory)
}

if (!invencible) { image_alpha = 1 }

if (global.hp <= 0) {
	global.hp = global.hp_max
	room_restart()
}
