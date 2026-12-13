if (state == enemy_state.dead) exit;

// Escala de dano RE4 (2005): 1.0 firepower = 150 HP internos
// Handgun base (1.0) = 150 | Shotgun base (4.0) = 600 de perto / 300 de longe
var _dmg = 150;
var _stagger_pwr = 1;
var _knockdown = false;

if (variable_global_exists("equiped") && global.equiped == 1) {
	_stagger_pwr = 2;
	if (instance_exists(obj_player) && point_distance(x, y, obj_player.x, obj_player.y) < 95) {
		_dmg = 600;
		_knockdown = true;
	} else {
		_dmg = 300;
	}
}

take_damage(_dmg, other.x, other.y, _stagger_pwr, _knockdown);
