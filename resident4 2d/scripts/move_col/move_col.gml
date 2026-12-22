function move_col(){

#region //movement

// correr / andar (em estado critico <= 400 HP: danger_walk = metade de wlk, danger_run = wlk)
var _em_perigo = (global.hp <= 400)
if (_em_perigo) {
	spd = key_sprint ? wlk : (wlk * 0.5)
} else {
	spd = key_sprint ? run : wlk
}

var _mx = key_right - key_left
var _my = key_down - key_up

// Normaliza diagonal para nao andar 41% mais rapido na diagonal
if (_mx != 0 && _my != 0) {
	var _inv = 0.70710678
	hsp = _mx * spd * _inv
	vsp = _my * spd * _inv
} else {
	hsp = _mx * spd
	vsp = _my * spd
}

#endregion

#region //collision

var _x0 = x;
var _y0 = y;

// Escorrega suavemente apenas em quinas/batentes (ate _corner_margin px), sem deslizar em paredes retas
var _corner_margin = 7;

if (hsp != 0 && place_meeting(x + hsp, y, obj_col)) {
	if (_my == 0) {
		var _nudge_y = 0;
		for (var _i = 1; _i <= _corner_margin; _i++) {
			var _livre_cima  = !place_meeting(x + hsp, y - _i, obj_col) && !place_meeting(x, y - _i, obj_col);
			var _livre_baixo = !place_meeting(x + hsp, y + _i, obj_col) && !place_meeting(x, y + _i, obj_col);
			if (_livre_cima != _livre_baixo) {
				_nudge_y = _livre_cima ? -1 : 1;
				break;
			}
		}
		if (_nudge_y != 0) {
			var _passo_n = min(abs(hsp), 1);
			if (!place_meeting(x, y + _nudge_y * _passo_n, obj_col)) {
				y += _nudge_y * _passo_n;
			}
		}
	}

	var _sx = sign(hsp);
	var _passos_x = ceil(abs(hsp));
	repeat (_passos_x) {
		if (!place_meeting(x + _sx, y, obj_col)) {
			x += _sx;
		} else {
			break;
		}
	}
	hsp = 0;
}

x += hsp;

if (vsp != 0 && place_meeting(x, y + vsp, obj_col)) {
	if (_mx == 0) {
		var _nudge_x = 0;
		for (var _i = 1; _i <= _corner_margin; _i++) {
			var _livre_esq = !place_meeting(x - _i, y + vsp, obj_col) && !place_meeting(x - _i, y, obj_col);
			var _livre_dir = !place_meeting(x + _i, y + vsp, obj_col) && !place_meeting(x + _i, y, obj_col);
			if (_livre_esq != _livre_dir) {
				_nudge_x = _livre_esq ? -1 : 1;
				break;
			}
		}
		if (_nudge_x != 0) {
			var _passo_n = min(abs(vsp), 1);
			if (!place_meeting(x + _nudge_x * _passo_n, y, obj_col)) {
				x += _nudge_x * _passo_n;
			}
		}
	}

	var _sy = sign(vsp);
	var _passos_y = ceil(abs(vsp));
	repeat (_passos_y) {
		if (!place_meeting(x, y + _sy, obj_col)) {
			y += _sy;
		} else {
			break;
		}
	}
	vsp = 0;
}

y += vsp;

// Registra se houve deslocamento real neste frame (inclusive deslizando em quinas/diagonais)
moveu_frame = (x != _x0 || y != _y0);
#endregion

}

// ============================================================================
// SISTEMA DE COLISAO SOLIDA + EMPURRAO POR VELOCIDADE (PLAYER <-> INIMIGOS)
// Impede qualquer entidade viva de pe de entrar dentro da outra, empurrando
// quem estiver mais lento/parado e sempre respeitando paredes (obj_col).
// ============================================================================

// Move uma instancia respeitando obj_col (retorna deslocamento real em X e Y)
function mover_entidade_seguro(_inst, _dx, _dy) {
	var _sx = _inst.x;
	var _sy = _inst.y;

	with (_inst) {
		if (_dx != 0) {
			if (!place_meeting(x + _dx, y, obj_col)) {
				x += _dx;
			} else {
				var _step_x = sign(_dx) * 0.5;
				var _rest_x = abs(_dx);
				while (_rest_x >= 0.5 && !place_meeting(x + _step_x, y, obj_col)) {
					x += _step_x;
					_rest_x -= 0.5;
				}
			}
		}

		if (_dy != 0) {
			if (!place_meeting(x, y + _dy, obj_col)) {
				y += _dy;
			} else {
				var _step_y = sign(_dy) * 0.5;
				var _rest_y = abs(_dy);
				while (_rest_y >= 0.5 && !place_meeting(x, y + _step_y, obj_col)) {
					y += _step_y;
					_rest_y -= 0.5;
				}
			}
		}
		depth = -y;
	}

	return [_inst.x - _sx, _inst.y - _sy];
}

// Verifica se uma entidade tem colisao fisica de corpo ativa no momento
function entidade_tem_colisao(_inst) {
	if (!instance_exists(_inst)) return false;

	if (_inst.object_index == obj_player) {
		if (_inst.state == player_state.death || _inst.state == player_state.vault) return false;
		return true;
	}

	// Inimigos caidos no chao (fall) ou mortos (dead) ou apontar (spot) ou sttager nao bloqueiam passagem
	if (object_is_ancestor(_inst.object_index, obj_enemy) || _inst.object_index == obj_enemy) {
		if (_inst.state == enemy_state.fall || _inst.state == enemy_state.dead 
		|| _inst.state == enemy_state.spot || _inst.state == enemy_state.stagger) return false;
		return true;
	}

	return false;
}

// Retorna true se a entidade esta plantada executando ataque e nao pode ser empurrada
function entidade_travada_empurrao(_inst) {
	if (object_is_ancestor(_inst.object_index, obj_enemy) || _inst.object_index == obj_enemy) {
		return (_inst.state == enemy_state.attack || _inst.state == enemy_state.ranged);
	}
	return false;
}

// Resolve todas as sobreposicoes entre player e inimigos (rodado no End Step do obj_game)
function resolver_colisoes_entidades() {
	if (variable_global_exists("pausa") && global.pausa) exit;

	// Coleta todas as entidades solidas ativas na room
	var _ents = [];
	with (obj_player) {
		if (entidade_tem_colisao(id)) array_push(_ents, id);
	}
	with (obj_enemy) {
		if (entidade_tem_colisao(id)) array_push(_ents, id);
	}

	var _count = array_length(_ents);
	if (_count < 2) exit;

	// 3 iteracoes resolvem grupos/paredes sem tremor e sem sobreposicao
	var _iters = 3;
	for (var _it = 0; _it < _iters; _it++) {
		var _houve_colisao = false;

		for (var _i = 0; _i < _count - 1; _i++) {
			var _a = _ents[_i];
			var _ra = variable_instance_exists(_a, "col_radius") ? _a.col_radius : 7;

			for (var _j = _i + 1; _j < _count; _j++) {
				var _b = _ents[_j];
				var _rb = variable_instance_exists(_b, "col_radius") ? _b.col_radius : 7;

				var _min_dist = _ra + _rb;
				var _dx = _b.x - _a.x;
				var _dy = _b.y - _a.y;

				// Fast reject por caixa antes da raiz quadrada
				if (abs(_dx) >= _min_dist || abs(_dy) >= _min_dist) continue;

				var _dist = sqrt(_dx * _dx + _dy * _dy);
				if (_dist >= _min_dist) continue;

				_houve_colisao = true;
				var _overlap = _min_dist - _dist;

				var _nx, _ny;
				if (_dist > 0.001) {
					_nx = _dx / _dist;
					_ny = _dy / _dist;
				} else {
					var _ang = ((_i * 73 + _j * 137) mod 360);
					_nx = lengthdir_x(1, _ang);
					_ny = lengthdir_y(1, _ang);
				}

				var _lock_a = entidade_travada_empurrao(_a);
				var _lock_b = entidade_travada_empurrao(_b);
				if (_lock_a && _lock_b) continue;

				var _ratio_b = 0.5; // quanto B cede (empurrado por A)
				var _ratio_a = 0.5;

				if (_lock_a) {
					// A esta atacando: nao pode ser empurrado; B desvia 100%
					_ratio_a = 0.0;
					_ratio_b = 1.0;
				} else if (_lock_b) {
					// B esta atacando: nao pode ser empurrado; A desvia 100%
					_ratio_a = 1.0;
					_ratio_b = 0.0;
				} else {
					// Calcula a forca de empurrao baseada na velocidade na direcao do outro (+ massa)
					var _vax = variable_instance_exists(_a, "vel_x") ? _a.vel_x : 0;
					var _vay = variable_instance_exists(_a, "vel_y") ? _a.vel_y : 0;
					var _vbx = variable_instance_exists(_b, "vel_x") ? _b.vel_x : 0;
					var _vby = variable_instance_exists(_b, "vel_y") ? _b.vel_y : 0;

					var _ma = variable_instance_exists(_a, "push_mass") ? _a.push_mass : 1.0;
					var _mb = variable_instance_exists(_b, "push_mass") ? _b.push_mass : 1.0;

					// Velocidade de A empurrando em direcao a B, e de B empurrando em direcao a A
					var _push_a = (max(0, _vax * _nx + _vay * _ny) + point_distance(0, 0, _vax, _vay) * 0.25) * _ma;
					var _push_b = (max(0, -(_vbx * _nx + _vby * _ny)) + point_distance(0, 0, _vbx, _vby) * 0.25) * _mb;

					var _total = _push_a + _push_b;

					if (_total > 0.01) {
						// Quem esta mais rapido empurra mais o outro (com pequeno limite para contato firme)
						_ratio_b = clamp(_push_a / _total, 0.12, 0.88);
						// Se um deles esta completamente parado, o que esta em movimento empurra quase tudo
						if (_push_b <= 0.01 && _push_a > 0.05) _ratio_b = 0.92;
						else if (_push_a <= 0.01 && _push_b > 0.05) _ratio_b = 0.08;
					} else {
						// Ambos parados: divide proporcionalmente pela massa
						_ratio_b = _ma / (_ma + _mb);
					}

					_ratio_a = 1.0 - _ratio_b;
				}

				var _want_ax = -_nx * _overlap * _ratio_a;
				var _want_ay = -_ny * _overlap * _ratio_a;
				var _want_bx =  _nx * _overlap * _ratio_b;
				var _want_by =  _ny * _overlap * _ratio_b;

				var _mov_a = (_ratio_a > 0) ? mover_entidade_seguro(_a, _want_ax, _want_ay) : [0, 0];
				var _mov_b = (_ratio_b > 0) ? mover_entidade_seguro(_b, _want_bx, _want_by) : [0, 0];

				// Se B travou numa parede (obj_col), joga o resto da separacao para A (so se A nao estiver travado atacando)
				var _rem_bx = _want_bx - _mov_b[0];
				var _rem_by = _want_by - _mov_b[1];
				if (!_lock_a && (abs(_rem_bx) > 0.01 || abs(_rem_by) > 0.01)) {
					mover_entidade_seguro(_a, -_rem_bx, -_rem_by);
				}

				var _rem_ax = _want_ax - _mov_a[0];
				var _rem_ay = _want_ay - _mov_a[1];
				if (!_lock_b && (abs(_rem_ax) > 0.01 || abs(_rem_ay) > 0.01)) {
					mover_entidade_seguro(_b, -_rem_ax, -_rem_ay);
				}
			}
		}

		if (!_houve_colisao) break;
	}
}
