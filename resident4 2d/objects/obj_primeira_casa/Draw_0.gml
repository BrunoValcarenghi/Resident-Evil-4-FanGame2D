// Mapeia as colisoes manuais da Room no 1o frame
if (!colisoes_prontas) {
	inicializar_colisoes();
}

// Garante a fila limpa antes de montar as camadas acima neste frame
if (instance_exists(camada_acima)) {
	array_resize(camada_acima.fila, 0);
}

// Atualiza empurrao da porta lateral, sala atual e alterna obj_col <-> obj_col_interior (por andar)
atualizar_empurrao();
atualizar_sala_atual();
var _dentro_casa = (sala_atual != "fora");
var _andar_atual = variable_global_exists("andar") ? global.andar : 1;
if (!_dentro_casa && _andar_atual != 1) {
	global.andar = 1;
	_andar_atual = 1;
}
if (_dentro_casa != dentro_antes || _andar_atual != andar_antes) {
	aplicar_colisoes(_dentro_casa, _andar_atual);
	if (_dentro_casa != dentro_antes && instance_exists(obj_cam)) {
		obj_cam.zoom_target = _dentro_casa ? zoom_interior : 1.0;
	}
	dentro_antes = _dentro_casa;
	andar_antes  = _andar_atual;
}

var _player_atras = !_dentro_casa
	&& instance_exists(obj_player)
	&& distance_to_object(obj_player) < distancia_master
	&& obj_player.y < (y + y_frente);

// Atualiza transicao suave dos alphas (sala nova entra mais rapido, sala antiga some bem suave)
if (!variable_global_exists("pausa") || !global.pausa) {
	var _alvo_entrada  = (sala_atual == "entrada")  ? 1 : 0;
	var _alvo_sala     = (sala_atual == "sala")     ? 1 : 0;
	var _alvo_escada   = (sala_atual == "escada")   ? 1 : 0;
	var _alvo_escada_2 = (sala_atual == "escada_2") ? 1 : 0;
	var _alvo_teto     = _dentro_casa ? 0 : (_player_atras ? 0.6 : 1);

	alpha_entrada    = lerp(alpha_entrada,    _alvo_entrada,  (_alvo_entrada  > alpha_entrada)    ? fade_vel_in : fade_vel_out);
	alpha_sala       = lerp(alpha_sala,       _alvo_sala,     (_alvo_sala     > alpha_sala)       ? fade_vel_in : fade_vel_out);
	alpha_escada     = lerp(alpha_escada,     _alvo_escada,   (_alvo_escada   > alpha_escada)     ? fade_vel_in : fade_vel_out);
	alpha_escada_2   = lerp(alpha_escada_2,   _alvo_escada_2, (_alvo_escada_2 > alpha_escada_2)   ? fade_vel_in : fade_vel_out);
	alpha_teto_acima = lerp(alpha_teto_acima, _alvo_teto,     (_alvo_teto     < alpha_teto_acima) ? fade_vel_in : fade_vel_out);

	if (abs(alpha_entrada    - _alvo_entrada)  < 0.005) alpha_entrada    = _alvo_entrada;
	if (abs(alpha_sala       - _alvo_sala)     < 0.005) alpha_sala       = _alvo_sala;
	if (abs(alpha_escada     - _alvo_escada)   < 0.005) alpha_escada     = _alvo_escada;
	if (abs(alpha_escada_2   - _alvo_escada_2) < 0.005) alpha_escada_2   = _alvo_escada_2;
	if (abs(alpha_teto_acima - _alvo_teto)     < 0.005) alpha_teto_acima = _alvo_teto;

	// Atualiza fade e recorte suave do filtro atmosferico
	var _alvo_filtro = _dentro_casa ? 1 : 0;
	filtro_alpha = lerp(filtro_alpha, _alvo_filtro, filtro_fade_vel);
	if (abs(filtro_alpha - _alvo_filtro) < 0.005) filtro_alpha = _alvo_filtro;

	if (_dentro_casa && variable_struct_exists(retangulos_salas, sala_atual)) {
		var _alvo_ret = variable_struct_get(retangulos_salas, sala_atual);
		if (!filtro_init || filtro_alpha < 0.05) {
			filtro_ret.x1 = _alvo_ret.x1;
			filtro_ret.y1 = _alvo_ret.y1;
			filtro_ret.x2 = _alvo_ret.x2;
			filtro_ret.y2 = _alvo_ret.y2;
			filtro_init   = true;
		} else {
			filtro_ret.x1 = lerp(filtro_ret.x1, _alvo_ret.x1, 0.22);
			filtro_ret.y1 = lerp(filtro_ret.y1, _alvo_ret.y1, 0.22);
			filtro_ret.x2 = lerp(filtro_ret.x2, _alvo_ret.x2, 0.22);
			filtro_ret.y2 = lerp(filtro_ret.y2, _alvo_ret.y2, 0.22);
		}
	} else if (filtro_alpha == 0) {
		filtro_init = false;
	}
}

// 1) Base externa (telhado nos comodos fechados + varanda/fachada)
if (_player_atras || _dentro_casa || alpha_entrada > 0 || alpha_sala > 0 || alpha_escada > 0 || alpha_escada_2 > 0) {
	draw_interior(3, 1);
}
draw_interior(2, 1);

// 2) Interiores:
// - Camada de baixo (chao + paredes internas: 5, 8, 12, 15) SEMPRE abaixo do player
// - Camada de cima (moldura + batentes: 6, 9, 11, 14) SEMPRE acima do player (via camada_acima)
if (alpha_entrada > 0 && sala_atual != "entrada") {
	draw_interior(5, alpha_entrada);
	draw_interior(6, alpha_entrada, true);
}
if (alpha_sala > 0 && sala_atual != "sala") {
	draw_interior(8, alpha_sala);
	draw_interior(9, alpha_sala, true);
}
if (alpha_escada > 0 && sala_atual != "escada") {
	draw_camada_escurecida(15, alpha_escada);
	draw_interior(12, alpha_escada);
	draw_interior(11, alpha_escada, true);
}
if (alpha_escada_2 > 0 && sala_atual != "escada_2") {
	draw_camada_escurecida(12, alpha_escada_2);
	draw_interior(15, alpha_escada_2);
	draw_interior(14, alpha_escada_2, true);
}

// Sala ativa sempre por cima durante a transicao entre comodos
if (sala_atual == "entrada" && alpha_entrada > 0) {
	draw_interior(5, alpha_entrada);
	draw_interior(6, alpha_entrada, true);
} else if (sala_atual == "sala" && alpha_sala > 0) {
	draw_interior(8, alpha_sala);
	draw_interior(9, alpha_sala, true);
} else if (sala_atual == "escada" && alpha_escada > 0) {
	draw_camada_escurecida(15, alpha_escada);
	draw_interior(12, alpha_escada);
	draw_interior(11, alpha_escada, true);
} else if (sala_atual == "escada_2" && alpha_escada_2 > 0) {
	draw_camada_escurecida(12, alpha_escada_2);
	draw_interior(15, alpha_escada_2);
	draw_interior(14, alpha_escada_2, true);
}

// 3) Telhado/grade da varanda com Y-sort (some suavemente ao entrar na casa)
if (alpha_teto_acima > 0) {
	draw_interior(3, alpha_teto_acima, true);
}
