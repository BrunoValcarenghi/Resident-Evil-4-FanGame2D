// ============================================================================
// SISTEMA CENTRALIZADO DE AUDIO (VOLUMES POR CATEGORIA + PAUSA POR ROOM)
// Categorias suportadas:
//   "sfx"    -> Efeitos de gameplay (tiros, passos, impactos) - pausam ao sair da room
//   "voice"  -> Falas / grunhidos (Leon, Ganados, NPCs)       - pausam ao sair da room
//   "menu"   -> Interface / inventario / coleta               - tocam livremente no menu
//   "musica" -> Musica de fundo (BGM)                         - usa global.volume_musica
// ============================================================================

function audio_get_gain(_categoria, _vol = 1) {
	var _master = variable_global_exists("volume") ? global.volume : 1;
	// Mix base equilibrado para manter os sons de menu originais intactos e reduzir SFX/vozes mais altos
	switch (_categoria) {
		case "voice": {
			var _v = variable_global_exists("volume_voice") ? global.volume_voice : 1;
			return _master * _v * 0.22 * _vol;
		}
		case "menu": {
			var _m = variable_global_exists("volume_menu") ? global.volume_menu : 1;
			return _master * _m * 1.0 * _vol;
		}
		case "musica": {
			var _b = variable_global_exists("volume_musica") ? global.volume_musica : 1;
			return _master * _b * 0.35 * _vol;
		}
		default: {
			return _master * 0.35 * _vol;
		}
	}
}

// Registra um som de gameplay ativo para ser pausado/retomado ao trocar de room
function audio_registrar_gameplay(_snd) {
	if (_snd == -1) exit;
	if (!variable_global_exists("gameplay_audio_ids")) global.gameplay_audio_ids = [];

	// Limpa IDs ja finalizados para manter a lista enxuta
	for (var _i = array_length(global.gameplay_audio_ids) - 1; _i >= 0; _i--) {
		var _id = global.gameplay_audio_ids[_i];
		if (!audio_is_playing(_id)) {
			array_delete(global.gameplay_audio_ids, _i, 1);
		}
	}
	array_push(global.gameplay_audio_ids, _snd);
}

// Toca um som respeitando a categoria de volume e registrando para pausa por room quando for gameplay
function audio_tocar(_som, _categoria = "sfx", _vol = 1, _loop = false, _pitch_min = 1, _pitch_max = 1, _prio = 10) {
	var _gain = audio_get_gain(_categoria, _vol);
	var _snd  = audio_play_sound(_som, _prio, _loop, _gain);
	if (_pitch_min != 1 || _pitch_max != 1) {
		audio_sound_pitch(_snd, random_range(_pitch_min, _pitch_max));
	}

	if (_categoria == "sfx" || _categoria == "voice") {
		audio_registrar_gameplay(_snd);
	} else if (_categoria == "musica") {
		global.bgm_sound_id = _snd;
	}
	return _snd;
}

// Helper pronto para futuras musicas de fundo (para a anterior e inicia a nova com global.volume_musica)
function audio_tocar_musica(_som, _vol = 1, _loop = true) {
	if (variable_global_exists("bgm_sound_id") && global.bgm_sound_id != -1 && audio_is_playing(global.bgm_sound_id)) {
		audio_stop_sound(global.bgm_sound_id);
	}
	return audio_tocar(_som, "musica", _vol, _loop, 1, 1, 5);
}

// Atualiza o volume da musica atual em tempo real (util para o menu de Configuracoes)
function audio_atualizar_volume_musica(_vol = 1, _tempo_ms = 0) {
	if (variable_global_exists("bgm_sound_id") && global.bgm_sound_id != -1 && audio_is_playing(global.bgm_sound_id)) {
		audio_sound_gain(global.bgm_sound_id, audio_get_gain("musica", _vol), _tempo_ms);
	}
}

// Pausa todos os audios de gameplay da sala anterior e retoma os salvos da sala atual
function atualizar_audio_troca_room() {
	if (!variable_global_exists("gameplay_audio_ids")) global.gameplay_audio_ids = [];
	if (!variable_global_exists("room_paused_audios")) global.room_paused_audios = {};
	if (!variable_global_exists("ultima_room"))        global.ultima_room = room;

	if (room == global.ultima_room) exit;

	// 1) Pausa todos os sons de gameplay que estavam tocando na sala anterior
	var _prev_key = string(global.ultima_room);
	var _pausados = [];
	for (var _i = 0; _i < array_length(global.gameplay_audio_ids); _i++) {
		var _sid = global.gameplay_audio_ids[_i];
		if (audio_is_playing(_sid)) {
			audio_pause_sound(_sid);
			array_push(_pausados, _sid);
		}
	}
	if (array_length(_pausados) > 0) {
		global.room_paused_audios[$ _prev_key] = _pausados;
	}
	global.gameplay_audio_ids = [];

	// 2) Se a nova room tinha audios pausados (ex: voltando do inventario pra Room1), retoma exatamente de onde pararam!
	var _curr_key = string(room);
	if (variable_struct_exists(global.room_paused_audios, _curr_key)) {
		var _lista = global.room_paused_audios[$ _curr_key];
		for (var _j = 0; _j < array_length(_lista); _j++) {
			var _rsid = _lista[_j];
			if (audio_is_paused(_rsid)) {
				audio_resume_sound(_rsid);
				array_push(global.gameplay_audio_ids, _rsid);
			}
		}
		variable_struct_remove(global.room_paused_audios, _curr_key);
	}

	global.ultima_room = room;
}

function audio_random(_som, vol = 1, _min = 0.92, _max = 1.08, _categoria = "sfx"){
	if (!audio_is_playing(_som)){
		return audio_tocar(_som, _categoria, vol, false, _min, _max, 1);
	}
	return -1;
}

// Escolhe aleatoriamente um som dentro de um array de variacoes e toca com leve variacao de pitch
function audio_escolher(_sons, _vol = 1, _pitch_min = 0.96, _pitch_max = 1.04, _categoria = "sfx"){
	if (!is_array(_sons) || array_length(_sons) <= 0) return -1;
	var _escolhido = _sons[irandom(array_length(_sons) - 1)];
	return audio_tocar(_escolhido, _categoria, _vol, false, _pitch_min, _pitch_max, 10);
}
