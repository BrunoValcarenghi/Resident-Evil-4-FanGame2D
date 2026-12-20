distancia_master = 1;

// Linha divisoria Y (relativa ao topo da sprite) que separa "na frente" e "atras" da varanda
// Baseado na colisao da grade da varanda (y = 380..384 com a casa em y = 96 -> offset ~286)
y_frente = 286;

// Zonas internas da casa (coordenadas relativas ao x, y da sprite 264x317)
zona_entrada = { x1: 13, y1: 145, x2: 172, y2: 236, y2_sair: 256 };

// Estado atual do player na casa: "fora", "entrada", "sala", "escada", "escada_2"
sala_atual    = "fora";
dentro_antes  = undefined;
andar_antes   = -1;
zoom_interior = 1.35; // zoom da camera quando o Leon estiver dentro da casa (1.0 = normal)

// Empurrao suave nas portas laterais (impede o Leon de ficar parado no meio da parede dupla)
empurrao_ativo  = false;
empurrao_alvo_x = 0;
empurrao_vel    = 1.5;
empurrao_timer  = 0;

iniciar_empurrao = function(_alvo_x) {
	empurrao_ativo  = true;
	empurrao_alvo_x = _alvo_x;
	empurrao_timer  = 30; // limite maximo (~0.5s) pra nunca travar brigando com um Ganado na porta
};

atualizar_empurrao = function() {
	if (!empurrao_ativo) return;
	if (!instance_exists(obj_player)) {
		empurrao_ativo = false;
		return;
	}
	if (variable_global_exists("pausa") && global.pausa) return;

	empurrao_timer--;
	if (empurrao_timer <= 0) {
		empurrao_ativo = false;
		return;
	}

	var _dx    = empurrao_alvo_x - obj_player.x;
	var _passo = (abs(_dx) <= empurrao_vel) ? _dx : (sign(_dx) * empurrao_vel);

	// Respeita paredes (obj_col / obj_col_interior): se bater em algo, cancela o empurrao
	var _bateu = false;
	with (obj_player) {
		if (!place_meeting(x + _passo, y, obj_col)) {
			x += _passo;
		} else {
			_bateu = true;
		}
	}

	if (_bateu || abs(empurrao_alvo_x - obj_player.x) < 0.05) {
		empurrao_ativo = false;
	}
};

// Alphas suavizados (transicao suave ao entrar/trocar de comodo)
alpha_entrada    = 0;
alpha_sala       = 0;
alpha_escada     = 0;
alpha_escada_2   = 0;
alpha_teto_acima = 1;
fade_vel_in      = 0.25; // velocidade da sala nova aparecendo
fade_vel_out     = 0.10; // velocidade da sala antiga sumindo (bem mais suave)

// Filtro atmosferico dentro da casa (ajuste facil aqui!)
filtro_cor          = #49343D;
filtro_alpha_dentro = 0.15; // opacidade dentro do comodo atual
filtro_alpha_fora   = 0.65; // opacidade em tudo fora do comodo atual
filtro_fade_vel     = 0.12; // velocidade do fade do filtro ao entrar/sair da casa

filtro_alpha = 0; // fator 0..1 do filtro (0 = fora da casa, 1 = dentro)
filtro_ret   = { x1: 5, y1: 145, x2: 180, y2: 256 }; // retangulo atual do comodo (suavizado)
filtro_init  = false;

// Limites exatos em pixels de cada comodo para o recorte do filtro
retangulos_salas = {
	entrada:  { x1: 5,   y1: 145, x2: 180, y2: 256 },
	sala:     { x1: 5,   y1: 33,  x2: 180, y2: 192 },
	escada:   { x1: 181, y1: 33,  x2: 260, y2: 224 },
	escada_2: { x1: 181, y1: 33,  x2: 260, y2: 224 }
};

draw_filtro_interior = function() {
	if (filtro_alpha <= 0.005) return;

	var _cam = view_camera[0];
	var _vx1 = camera_get_view_x(_cam) - 32;
	var _vy1 = camera_get_view_y(_cam) - 32;
	var _vx2 = _vx1 + camera_get_view_width(_cam) + 64;
	var _vy2 = _vy1 + camera_get_view_height(_cam) + 64;

	var _rx1 = x + filtro_ret.x1;
	var _ry1 = y + filtro_ret.y1;
	var _rx2 = x + filtro_ret.x2;
	var _ry2 = y + filtro_ret.y2;

	var _prev_col   = draw_get_color();
	var _prev_alpha = draw_get_alpha();
	draw_set_color(filtro_cor);

	// 1) Tudo FORA do comodo atual (4 faixas sem sobreposicao)
	var _a_fora = filtro_alpha_fora * filtro_alpha;
	if (_a_fora > 0.002) {
		draw_set_alpha(_a_fora);
		if (_ry1 > _vy1) draw_rectangle(_vx1, _vy1, _vx2, _ry1 - 1, false); // cima
		if (_ry2 < _vy2) draw_rectangle(_vx1, _ry2 + 1, _vx2, _vy2, false); // baixo
		if (_rx1 > _vx1) draw_rectangle(_vx1, _ry1, _rx1 - 1, _ry2, false); // esquerda
		if (_rx2 < _vx2) draw_rectangle(_rx2 + 1, _ry1, _vx2, _ry2, false); // direita
	}

	// 2) Dentro do comodo atual
	var _a_dentro = filtro_alpha_dentro * filtro_alpha;
	if (_a_dentro > 0.002) {
		draw_set_alpha(_a_dentro);
		draw_rectangle(_rx1, _ry1, _rx2, _ry2, false);
	}

	draw_set_color(_prev_col);
	draw_set_alpha(_prev_alpha);
};

// Sombra exata (#49343D com alpha 198/255) em TODA a silhueta da camada de baixo (sem recorte/borda)
cor_sombra_escada   = #49343D;
alpha_sombra_escada = 198 / 255;

draw_camada_escurecida = function(_frame, _alpha) {
	draw_interior(_frame, _alpha);
	gpu_set_fog(true, cor_sombra_escada, 0, 0);
	draw_interior(_frame, _alpha * alpha_sombra_escada);
	gpu_set_fog(false, c_white, 0, 0);
};

// Retorna o alpha atual de uma sala pelo nome (usado por obj_escuro_interior / obj_claro_interior)
get_alpha_sala = function(_nome) {
	switch (_nome) {
		case "entrada":  return alpha_entrada;
		case "sala":     return alpha_sala;
		case "escada":   return alpha_escada;
		case "escada_2": return alpha_escada_2;
		case "dentro":   return max(alpha_entrada, alpha_sala, alpha_escada, alpha_escada_2);
	}
	return 0;
};

// Colisoes manuais da Room:
// - cols_externa: obj_col colocados na area da casa (desativados quando entrar na casa)
// - cols_interna: obj_col_interior colocados manualmente dentro da casa (ativados quando entrar na casa)
colisoes_prontas = false;
cols_externa     = [];
cols_interna     = [];

set_col_grupo = function(_lista, _ativo, _spr) {
	var _len = array_length(_lista);
	for (var _i = 0; _i < _len; _i++) {
		var _c = _lista[_i];
		if (instance_exists(_c)) {
			_c.sprite_index = _ativo ? _spr : -1;
			_c.mask_index   = _ativo ? _spr : -1;
		}
	}
};

// Mapeia no 1o frame os obj_col (externos) e obj_col_interior (internos) colocados na area desta casa
inicializar_colisoes = function() {
	if (colisoes_prontas) return;
	colisoes_prontas = true;

	var _casa = id;

	// Colisoes externas da parede da casa (nao pega a grade da varanda em y + 284)
	with (obj_col) {
		if (object_index == obj_col) {
			if (x >= _casa.x - 4 && x <= _casa.x + 264 && y >= _casa.y && y <= _casa.y + 250) {
				array_push(_casa.cols_externa, id);
			}
		}
	}

	// Colisoes internas colocadas manualmente com obj_col_interior dentro da casa
	with (obj_col_interior) {
		if (x >= _casa.x - 4 && x <= _casa.x + 268 && y >= _casa.y && y <= _casa.y + 270) {
			array_push(_casa.cols_interna, id);
		}
	}

	// Colisoes de mobilia/objetos baixos marcados como interior = true dentro da casa
	with (obj_col_objeto) {
		if (interior && x >= _casa.x - 4 && x <= _casa.x + 268 && y >= _casa.y && y <= _casa.y + 270) {
			array_push(_casa.cols_interna, id);
		}
	}

	aplicar_colisoes(sala_atual != "fora", global.andar);
};

// Liga/desliga colisoes externas e filtra colisoes internas pelo andar atual (obj_col_interior / obj_col_objeto)
aplicar_colisoes = function(_dentro, _andar = 1) {
	set_col_grupo(cols_externa, !_dentro, spr_col);

	var _len = array_length(cols_interna);
	for (var _i = 0; _i < _len; _i++) {
		var _c = cols_interna[_i];
		if (instance_exists(_c)) {
			var _col_andar = variable_instance_exists(_c, "andar") ? _c.andar : 1;
			var _ativo = _dentro && (_col_andar == _andar);
			var _spr   = object_get_sprite(_c.object_index);
			_c.sprite_index = _ativo ? _spr : -1;
			_c.mask_index   = _ativo ? _spr : -1;
		}
	}
};

// Atualiza em qual sala da casa o player esta (usa direcao de movimento para trocar antes de atravessar a borda)
atualizar_sala_atual = function() {
	if (empurrao_ativo) return;
	if (!instance_exists(obj_player)) {
		sala_atual = "fora";
		return;
	}

	var _px = obj_player.x - x;
	var _py = obj_player.y - y;
	var _mx = obj_player.key_right - obj_player.key_left;
	var _my = obj_player.key_down  - obj_player.key_up;

	switch (sala_atual) {
		case "fora":
			if (_px >= zona_entrada.x1 && _px <= zona_entrada.x2 && _py >= zona_entrada.y1 && _py <= zona_entrada.y2) {
				if (_my < 0 || _py <= zona_entrada.y2 - 4) {
					sala_atual = "entrada";
				}
			}
		break;

		case "entrada":
			// Saindo pela porta da frente (troca ja no batente antes dos pes passarem da borda)
			if ((_my > 0 && _px >= 116 && _px <= 164 && _py > 240)
				|| _py > zona_entrada.y2_sair || _px < zona_entrada.x1 - 8 || _px > zona_entrada.x2 + 8) {
				sala_atual = "fora";
			} else if (_px >= 13 && _px <= 54 && (_py < 170 || (_my < 0 && _py < 180))) {
				sala_atual = "sala";
			}
		break;

		case "sala":
			// Descendo pra entrada (troca antes dos pes aparecerem abaixo da borda)
			if (_px >= 13 && _px <= 54 && (_py > 184 || (_my > 0 && _py > 172))) {
				sala_atual = "entrada";
			// Indo pra direita pra escada (troca + empurrao curto na boca da porta)
			} else if (_py >= 84 && _py <= 140 && (_px > 184 || (_mx > 0 && _px > 174))) {
				sala_atual = "escada";
				iniciar_empurrao(x + 184);
			} else if (_px < 0 || _py < 25 || _py > 260) {
				sala_atual = "fora";
			}
		break;

		case "escada":
			// Subindo pro 2o andar pela escada (descendo os degraus na direita x = 220..254)
			if (_px >= 220 && _px <= 254 && (_py > 176 || (_my > 0 && _py > 168))) {
				sala_atual   = "escada_2";
				global.andar = 2;
			// Voltando pra esquerda pra sala (troca + empurrao curto na boca da porta)
			} else if (_py >= 84 && _py <= 140 && (_px < 176 || (_mx < 0 && _px < 188))) {
				sala_atual = "sala";
				iniciar_empurrao(x + 178);
			} else if (_px > 264 || _py < 25 || _py > 235) {
				sala_atual = "fora";
			}
		break;

		case "escada_2":
			// Descendo pro 1o andar pela escada (subindo os degraus na direita x = 220..254)
			if (_px >= 220 && _px <= 254 && (_py < 128 || (_my < 0 && _py < 136))) {
				sala_atual   = "escada";
				global.andar = 1;
			}
		break;
	}
};

// Cria uma camada filha (obj_camada_interior) na depth desejada
criar_camada = function(_depth) {
	return instance_create_depth(x, y, _depth, obj_camada_interior, {
		dono: id,
		spr: sprite_index
	});
};

// Usa Y-sort na linha da varanda:
// - Quem tiver y > (y + y_frente) (na frente da varanda) fica NA FRENTE desta camada
// - Quem tiver y < (y + y_frente) (na varanda / dentro / atras da casa) fica ATRAS desta camada
camada_acima = criar_camada(-(y + y_frente));

// Camada dedicada para o filtro atmosferico (acima de player/inimigos/paredes, abaixo do HUD/cursor)
var _max_depth_filtro = -max(10000, room_height + 1000);
if (variable_global_exists("max_depth")) {
	_max_depth_filtro = min(global.max_depth, _max_depth_filtro);
}
camada_filtro = criar_camada(_max_depth_filtro + 150);
camada_filtro.desenhar_extra = method(id, draw_filtro_interior);

// Desenha um frame da casa:
// - draw_interior(index, alpha)                  -> desenha abaixo do player (depth da casa)
// - draw_interior(index, alpha, true)            -> desenha acima do player (obj_camada_interior)
// - draw_interior(index, alpha, camada)          -> desenha em uma camada especifica criada com criar_camada(depth)
// - draw_interior(index, alpha, noone, cor)      -> desenha abaixo do player com cor/escurecimento (image_blend)
draw_interior = function(_index, _alpha = 1, _camada = noone, _cor = c_white) {
	if (is_bool(_camada)) {
		if (_camada) {
			if (instance_exists(camada_acima)) camada_acima.add_desenho(_index, _alpha);
			exit;
		}
	} else if (_camada != noone && instance_exists(_camada)) {
		_camada.add_desenho(_index, _alpha);
		exit;
	}

	draw_sprite_ext(sprite_index, _index, x, y, 1, 1, 0, _cor, _alpha);
};
