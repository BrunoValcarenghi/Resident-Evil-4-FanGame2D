// load language and display mode
// carga idioma e modo de visualización
// carrega idioma e modo de exibição
ini_open("save.sav")

global.display = ini_read_real("game", "display", 1)

ini_close()


// set display mode
// aplica modo de visualización
// aplica modo de exibição
if global.display = 1 window_set_fullscreen(true);
else window_set_fullscreen(false);


// start global variables
// inicializar variables globales
// iniciar variaveis globais
// Volumes separados (0..1 - prontos para o menu de Configuracoes e futuro sistema de Save)
global.volume        = 1.0; // Volume geral / SFX de jogo (0..1)
global.volume_voice  = 1.0; // Volume das falas / vozes (0..1)
global.volume_menu   = 1.0; // Volume dos sons de menu / inventario / HUD (0..1)
global.volume_musica = 1.0; // Volume da musica de fundo (0..1 - preparado para futuras musicas)

// Controle de musica e pausa automatica de audios de gameplay ao trocar de room
global.bgm_sound_id       = -1;
global.gameplay_audio_ids = [];
global.room_paused_audios = {};
global.ultima_room        = room;
global.maleta = 0
global.maleta_size = global.maletas[global.maleta][1]

// Vida estilo RE4 classico 2005 (240 HP por barra; salvar no futuro sistema de save)
global.hp_limit    = 2400; // 10 barras (limite maximo com 20 Ervas Amarelas)
global.hp_max      = 1200; // 5 barras iniciais (+60 HP por Erva Amarela combinada)
global.hp          = 1200; // vida atual (Verde > 800 | Amarelo <= 800 | Vermelho <= 400)
global.hp_draw     = global.hp; // valor suavizado (lerp) para animar a barra colorida no HUD
global.ptas = 0;
global.equiped = 0;
global.equiped_slot = [0, 0];

// Profundidade maxima negativa dinamica (garante HUD/cursor/transicoes sempre acima de qualquer depth = -y)
global.max_depth = -max(10000, room_height + 1000);

// Andar atual do player (1 = terreo/exterior, 2 = segundo andar, etc.)
global.andar = 1;

// Estado da tela de coleta de drops / pausa
global.pausa             = false;
global.pickup_ativo      = false;
global.pickup_item       = noone;
global.pickup_drop_inst  = noone;
global.pickup_confirmar  = false;
global.pickup_opcao_sim  = true;
global.pickup_input_lock = 0;

if global.inventory = noone {
	zerar_inventario()
	inicial_inventario()
}