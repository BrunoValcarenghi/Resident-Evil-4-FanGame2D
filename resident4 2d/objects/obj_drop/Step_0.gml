depth = -y + 12

// So interage se o drop estiver no mesmo andar que o player
if (variable_global_exists("andar") && andar != global.andar) {
	exit;
}

if (global.pausa || (variable_global_exists("pickup_ativo") && global.pickup_ativo)) {
	exit;
}

alpha_timer+=.1
if alpha_timer >= 10 alpha_timer = 0

alpha = sin(alpha_timer)/4 +.7

if (instance_exists(obj_player)
&& obj_player.key_interactive
&& obj_player.state != player_state.kick
&& obj_player.state != player_state.hit
&& obj_player.state != player_state.death
&& distance_to_object(obj_player) < 10) {

	if (is_struct(item)) {
		iniciar_pickup_drop(id, item);
	}
	
}