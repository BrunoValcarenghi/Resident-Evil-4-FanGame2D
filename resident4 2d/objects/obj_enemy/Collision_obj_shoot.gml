if (state == enemy_state.dead) exit;

// Se a arma equipada for shotgun (global.equiped == 1), da mais dano/stagger e derruba de perto!
var _dmg = 1;
var _stagger_pwr = 1;
var _knockdown = false;

if (variable_global_exists("equiped") && global.equiped == 1) {
	_dmg = 3;
	_stagger_pwr = 2;
	if (instance_exists(obj_player) && point_distance(x, y, obj_player.x, obj_player.y) < 95) {
		_knockdown = true;
	}
}

take_damage(_dmg, other.x, other.y, _stagger_pwr, _knockdown);
