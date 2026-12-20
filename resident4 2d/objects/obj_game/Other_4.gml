// Evita duplicar obj_game persistente ao entrar/reiniciar rooms que tambem possuem obj_game
if (instance_number(obj_game) > 1 && id != instance_find(obj_game, 0)) {
	instance_destroy();
	exit;
}

// Recalcula max_depth dinamicamente para o tamanho da sala atual (suporta salas de 10.000, 20.000+ px)
global.max_depth = -max(10000, room_height + 1000);
global.andar     = 1;

// Sincroniza depths das camadas fixas de topo com o max_depth da sala
if (instance_exists(obj_interface)) obj_interface.depth = global.max_depth - 1;
if (instance_exists(obj_cursor))    obj_cursor.depth    = global.max_depth - 2;
if (layer_exists("transition"))     layer_depth("transition", global.max_depth - 5);
if (variable_global_exists("ps_blood_fx") && part_system_exists(global.ps_blood_fx)) {
	part_system_depth(global.ps_blood_fx, global.max_depth + 100);
}

// Pausa audios de gameplay da sala anterior e retoma os audios salvos da sala atual (se houver)
atualizar_audio_troca_room();
