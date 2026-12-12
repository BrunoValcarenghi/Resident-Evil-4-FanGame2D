depth = -y

if keyboard_check_pressed(vk_down) global.hp = clamp(global.hp - 0.5, 0, global.hp_max)
if keyboard_check_pressed(vk_up)   global.hp = clamp(global.hp + 0.5, 0, global.hp_max)
if keyboard_check_pressed(vk_left)  { global.hp_max = clamp(global.hp_max - 1, 1, global.hp_limit); global.hp = min(global.hp, global.hp_max) }
if keyboard_check_pressed(vk_right) { global.hp_max = clamp(global.hp_max + 1, 1, global.hp_limit) }

get_input()

player_sprite()

switch state{
	
	case 1:
		controle_status()
		move_col()
		break;
		
	case 2:
		controle_status()
		shoot()
		break;
		
	case 3:
		facada()
		break;
		
	default:
		controle_status()
		move_col()
		break;

}

if key_inventory {
	global.room_anterior = room
	room_goto(rm_inventory)
}

if !invencible{image_alpha = 1}

if global.hp <= 0 {
	global.hp = global.hp_max
	room_restart()
}

