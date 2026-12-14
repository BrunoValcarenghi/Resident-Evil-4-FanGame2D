if (state == enemy_state.dead) exit;

// Evita que o mesmo tiro penetrante acerte este inimigo duas vezes no mesmo voo
if (variable_instance_exists(other, "hit_list")) {
	if (array_contains(other.hit_list, id)) exit;
	array_push(other.hit_list, id);
}

// Dano real vindo da arma equipada (Firepower x 150)
var _dmg = variable_instance_exists(other, "dmg") ? other.dmg : 150;
var _cat = variable_instance_exists(other, "weapon_category") ? other.weapon_category : "handgun";
var _no_dropoff = variable_instance_exists(other, "no_dropoff") ? other.no_dropoff : false;

var _stagger_pwr = 1;
var _knockdown = false;

switch (_cat) {
	case "shotgun": {
		var _dist = variable_instance_exists(other, "origin_x")
			? point_distance(x, y, other.origin_x, other.origin_y)
			: (instance_exists(obj_player) ? point_distance(x, y, obj_player.x, obj_player.y) : 50);
		if (_dist < 95) {
			_stagger_pwr = 2;
			_knockdown = true;
		} else {
			_stagger_pwr = 1;
			if (!_no_dropoff) _dmg = round(_dmg * 0.5);
		}
		break;
	}
	case "magnum":
	case "special": {
		_stagger_pwr = 2;
		_knockdown = true;
		break;
	}
	case "rifle": {
		_stagger_pwr = 2;
		break;
	}
}

take_damage(_dmg, other.x, other.y, _stagger_pwr, _knockdown);

// Controla penetracao / destruicao do projetil aqui (evita race de ordem de eventos)
if (variable_instance_exists(other, "pierce_left")) {
	other.pierce_left -= 1;
	if (other.pierce_left <= 0) instance_destroy(other);
} else {
	instance_destroy(other);
}
