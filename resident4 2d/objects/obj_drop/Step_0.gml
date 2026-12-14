depth = -y

alpha_timer+=.1
if alpha_timer >= 10 alpha_timer = 0

alpha = sin(alpha_timer)/4 +.7

if instance_exists(obj_player) and obj_player.key_interactive and distance_to_object(obj_player) < 10{

	if item != 0{
		if item.type = "ptas"{
			global.ptas += item.valor
			audio_play_sound(sfx_get_ptas, 10, false, global.volume)
			instance_destroy()
		}
		else{
			var _res = add_inventario_item(item)
			if _res == 1{
				audio_play_sound(sfx_get_herb, 10, false, global.volume)
				instance_destroy()
			}
			else if _res == 2{
				audio_play_sound(sfx_get_herb, 10, false, global.volume)
				instance_destroy()
				global.room_anterior = room
				room_goto(rm_inventory)
			}
		}
	}
	
}