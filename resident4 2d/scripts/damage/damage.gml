function damage(_dmg = 300){


	if obj_player.invencible = false{
	
		obj_player.invencible = true;
		global.hp = max(0, global.hp - _dmg);
		
		if (global.hp > 0) {
			obj_player.state = player_state.hit;
			obj_player.image_index = 0;
			obj_player.alarm[1] = -1; // timer de 0.7s so comeca quando a animacao de hit terminar
		} else {
			obj_player.alarm[1] = obj_player.invencible_time;
		}
	
	}

	obj_player.alarm[2] = 1;

	shake(10)

	audio_random(sfx_damage)

}