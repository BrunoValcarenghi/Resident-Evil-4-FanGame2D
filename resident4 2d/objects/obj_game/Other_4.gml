// Evita duplicar obj_game persistente ao entrar/reiniciar rooms que tambem possuem obj_game
if (instance_number(obj_game) > 1 && id != instance_find(obj_game, 0)) {
	instance_destroy();
	exit;
}

// Pausa audios de gameplay da sala anterior e retoma os audios salvos da sala atual (se houver)
atualizar_audio_troca_room();
