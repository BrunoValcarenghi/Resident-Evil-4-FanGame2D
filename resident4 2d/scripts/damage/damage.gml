function damage(_dmg = 300){


	if obj_player.invencible = false{
	
		obj_player.invencible = true;
		obj_player.alarm[1] = obj_player.invencible_time;
		global.hp = max(0, global.hp - _dmg);
		
		if (global.hp > 0) {
			obj_player.state = player_state.hit;
			obj_player.image_index = 0;
		}
	
	}

	obj_player.alarm[2] = 1;

	shake(10)

	audio_random(sfx_damage)

}