function damage(_dmg = 300){

	if (!instance_exists(obj_player)) exit;
	if (obj_player.invencible || obj_player.state == player_state.vault) exit;

	obj_player.invencible = true;
		global.hp = max(0, global.hp - _dmg);
		
		// Som de impacto + voz do Leon (alternando entre as 5 variacoes de dano ou som de morte)
		audio_tocar(sfx_impact, "sfx", 1.0, false, 1, 1, 10);
		
		if (global.hp > 0) {
			// Se tomou dano no meio de uma recarga, interrompe o som do reload
			if (obj_player.reload_sound_id != -1 && audio_is_playing(obj_player.reload_sound_id)) {
				audio_stop_sound(obj_player.reload_sound_id);
			}
			obj_player.reload_sound_id = -1;
			obj_player.reload_weapon = noone;
			obj_player.state = player_state.hit;
			obj_player.image_index = 0;
			obj_player.alarm[1] = -1; // timer de 0.7s so comeca quando a animacao de hit terminar
			
			audio_escolher(obj_player.sfx_damage_list, 1.0, 0.97, 1.03, "voice");
		} else {
			obj_player.alarm[1] = obj_player.invencible_time;
			audio_tocar(sfx_leon_death_1, "voice", 1.0, false, 1, 1, 12);
		}

	obj_player.alarm[2] = 1;

	shake(10);

}
