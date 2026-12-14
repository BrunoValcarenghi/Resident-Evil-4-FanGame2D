if (state == enemy_state.dead) exit;

var _has_hit_list  = variable_instance_exists(other, "hit_list");
var _has_head_list = variable_instance_exists(other, "head_hit_list");
var _is_pellet     = variable_instance_exists(other, "is_pellet") ? other.is_pellet : false;
var _ja_levou_tiro = (_has_hit_list && array_contains(other.hit_list, id));
var _ja_levou_head = (_has_head_list && array_contains(other.head_hit_list, id));

var _dmg         = variable_instance_exists(other, "dmg") ? other.dmg : 150;
var _dmg_mult    = variable_instance_exists(other, "dmg_mult") ? other.dmg_mult : 1.0;
var _cat         = variable_instance_exists(other, "weapon_category") ? other.weapon_category : "handgun";
var _no_dropoff  = variable_instance_exists(other, "no_dropoff") ? other.no_dropoff : false;
var _crit_chance = variable_instance_exists(other, "head_crit_chance") ? other.head_crit_chance : 0.05;

// Origem real do disparo (evita virar o Ganado de costas ao acertar a cabeca)
var _src_x = variable_instance_exists(other, "origin_x") ? other.origin_x : (instance_exists(obj_player) ? obj_player.x : other.x);
var _src_y = variable_instance_exists(other, "origin_y") ? other.origin_y : (instance_exists(obj_player) ? obj_player.y : other.y);

// CASO ESPECIAL (SHOTGUN): um pellet menor acertou o corpo antes, e logo em seguida o projetil principal
// (ou outro chumbinho do mesmo tiro) atingiu a CABECA -> promove esse disparo para Headshot!
if (_ja_levou_tiro) {
	if (!_ja_levou_head && !_is_pellet && acertou_cabeca(other, true)) {
		if (_has_head_list) array_push(other.head_hit_list, id);

		var _close_range = variable_instance_exists(other, "shotgun_close_range") ? other.shotgun_close_range : 95;
		var _far_ratio   = variable_instance_exists(other, "shotgun_far_ratio")   ? other.shotgun_far_ratio   : 0.75;
		var _dist        = point_distance(x, y, _src_x, _src_y);
		var _perto       = (_dist <= _close_range);

		// Aplica apenas a diferenca do bonus de headshot (sem somar o dano base de novo!)
		var _base_dano = _perto ? _dmg : (_no_dropoff ? _dmg : max(1, round(_dmg * _far_ratio)));
		var _extra_dmg = max(1, round(_base_dano * (headshot_dmg_mult - 1.0)));
		var _head_pop  = false;

		if (_perto && random(1) < _crit_chance) {
			if (can_be_insta_crit) {
				_head_pop  = true;
				_extra_dmg = max(_base_dano * 10, hp);
			} else {
				_extra_dmg = max(_extra_dmg, round(_base_dano * 1.5));
			}
		} else if (can_be_insta_crit && hp - _extra_dmg <= 0) {
			_head_pop = true;
		}

		if (_head_pop) {
			audio_tocar(sfx_head_pop, "sfx", 1.15, false, 0.94, 1.06, 12);
			// Mesmo se o pellet anterior ja iniciou o fall de morte, promove direto para morte sem cabeca!
			hp = 0;
			is_dying = true;
			head_exploded = true;
			head_spurt_done = false;
			hit_flash = 8;
			spawn_sangue(ef_blood_head, x, y - 10);
			spawn_sangue(ef_blood_head, x + random_range(-3, 3), y - 12);
			if (voice_sound_id != -1 && audio_is_playing(voice_sound_id)) {
				audio_stop_sound(voice_sound_id);
			}
			var _anim_hs = (spr.headshot[facing] != noone) ? "headshot" : "fall";
			set_state(enemy_state.fall, _anim_hs);
			shake(9);
		} else {
			audio_tocar(sfx_headshot, "sfx", 1.05, false, 0.94, 1.06, 12);
			if (state != enemy_state.fall || !is_dying) {
				take_damage(_extra_dmg, _src_x, _src_y, stagger_threshold, false, false, other.x, other.y, true);
			}
			shake(6);
		}
	}

	// Destroi o projetil excedente do mesmo disparo
	if (variable_instance_exists(other, "pierce_left")) {
		other.pierce_left -= 1;
		if (other.pierce_left <= 0) instance_destroy(other);
	} else {
		instance_destroy(other);
	}
	exit;
}

if (_has_hit_list) array_push(other.hit_list, id);

_dmg = max(1, round(_dmg * _dmg_mult));

var _stagger_pwr    = 1;
var _knockdown      = false;
var _eh_headshot    = acertou_cabeca(other, false);
var _pode_crit_head = true;

if (_eh_headshot && _has_head_list) {
	array_push(other.head_hit_list, id);
}

switch (_cat) {
	case "shotgun": {
		var _close_range = variable_instance_exists(other, "shotgun_close_range") ? other.shotgun_close_range : 95;
		var _far_ratio   = variable_instance_exists(other, "shotgun_far_ratio")   ? other.shotgun_far_ratio   : 0.75;
		var _dist        = point_distance(x, y, _src_x, _src_y);

		if (_dist <= _close_range) {
			// Curta distancia: dano cheio + knockdown + permite critico na cabeca (38%)
			_stagger_pwr = 2;
			_knockdown   = true;
		} else {
			// Longa distancia: perde knockdown e critico na cabeca (igual RE4 2005) + queda de dano (exceto Exclusive)
			_stagger_pwr    = 1;
			_knockdown      = false;
			_pode_crit_head = false;
			if (!_no_dropoff) {
				_dmg = max(1, round(_dmg * _far_ratio));
			}
		}
		break;
	}
	case "magnum":
	case "special": {
		_stagger_pwr = 2;
		_knockdown   = true;
		break;
	}
	case "rifle": {
		_stagger_pwr = 2;
		break;
	}
}

// Regras de Headshot (RE4 2005: 38% critico letal nas escopetas de perto, Rifle 5x na cabeca, stagger imediato!)
var _eh_crit  = false;
var _head_pop = false;

if (_eh_headshot) {
	if (_pode_crit_head && random(1) < _crit_chance) {
		_eh_crit = true;
		if (can_be_insta_crit) {
			_head_pop = true;
			_dmg = max(_dmg * 10, hp);
		} else {
			_dmg = round(_dmg * 2.5);
		}
		_stagger_pwr = 2;
	} else {
		var _hs_mult = (_cat == "rifle") ? 5.0 : headshot_dmg_mult;
		_dmg = round(_dmg * _hs_mult);
		_stagger_pwr = max(_stagger_pwr, stagger_threshold);
		// Overkill na cabeca (ex: Shotgun/Rifle/Magnum fatal na cabeca) tambem estoura a cabeca!
		if (can_be_insta_crit && hp - _dmg <= 0 && (_cat == "shotgun" || _cat == "rifle" || _cat == "magnum" || _cat == "special")) {
			_head_pop = true;
		}
	}

	if (_head_pop) {
		audio_tocar(sfx_head_pop, "sfx", 1.15, false, 0.94, 1.06, 12);
	} else {
		audio_tocar(sfx_headshot, "sfx", 1.05, false, 0.94, 1.06, 12);
	}
}

take_damage(_dmg, _src_x, _src_y, _stagger_pwr, _knockdown, _head_pop, other.x, other.y, _eh_headshot);

// Chacoalho intermediario na tela ao acertar a cabeca (firme sem exagerar)
if (_eh_headshot) {
	shake(_head_pop ? 9 : 6);
}

// Controla penetracao / destruicao do projetil aqui (evita race de ordem de eventos)
if (variable_instance_exists(other, "pierce_left")) {
	other.pierce_left -= 1;
	if (other.pierce_left <= 0) instance_destroy(other);
} else {
	instance_destroy(other);
}
