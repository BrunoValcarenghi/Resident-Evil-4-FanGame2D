function audio_random(_som, vol = 1, _min = 0.92, _max = 1.08){
    if (!audio_is_playing(_som)){
		var _snd = audio_play_sound(_som, 1, false, global.volume * vol);
	    var _tom = random_range(_min, _max);
	    audio_sound_pitch(_snd, _tom);
	}
}

// Escolhe aleatoriamente um som dentro de um array de variacoes e toca com leve variacao de pitch
function audio_escolher(_sons, _vol = 1, _pitch_min = 0.96, _pitch_max = 1.04){
	if (!is_array(_sons) || array_length(_sons) <= 0) return -1;
	var _escolhido = _sons[irandom(array_length(_sons) - 1)];
	var _snd = audio_play_sound(_escolhido, 10, false, global.volume * _vol);
	if (_pitch_min != 1 || _pitch_max != 1) {
		audio_sound_pitch(_snd, random_range(_pitch_min, _pitch_max));
	}
	return _snd;
}
