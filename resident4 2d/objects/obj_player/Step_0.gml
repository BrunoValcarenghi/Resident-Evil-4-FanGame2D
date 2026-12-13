depth = -y

if keyboard_check_pressed(vk_down) global.hp = clamp(global.hp - 120, 0, global.hp_max)
if keyboard_check_pressed(vk_up)   global.hp = clamp(global.hp + 120, 0, global.hp_max)
if keyboard_check_pressed(vk_left)  { global.hp_max = clamp(global.hp_max - 60, 240, global.hp_limit); global.hp = min(global.hp, global.hp_max) }
if keyboard_check_pressed(vk_right) { global.hp_max = clamp(global.hp_max + 60, 240, global.hp_limit) }

get_input()

switch (state) {

	case player_state.idle:
	case player_state.walk:
	case player_state.run:
	case player_state.danger_idle:
	case player_state.danger_walk:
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

player_sprite()

// So abre inventario se nao estiver no meio de uma acao travada (chute/facada/hit)
if (key_inventory && state != player_state.kick && state != player_state.knife && state != player_state.hit) {
	global.room_anterior = room
	room_goto(rm_inventory)
}

if (!invencible) { image_alpha = 1 }

if (global.hp <= 0) {
	global.hp = global.hp_max
	room_restart()
}
