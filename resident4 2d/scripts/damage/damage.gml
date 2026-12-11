function damage(){


	if obj_player.invencible = false{
	
		obj_player.invencible = true;
		obj_player.alarm[1] = obj_player.invencible_time;
		global.hp = max(0, global.hp - 1);
	
	}

	obj_player.alarm[2] = 1;

	shake(10)

	audio_random(sfx_damage)

}