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
global.volume = 1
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

if global.inventory = noone {
	zerar_inventario()
	inicial_inventario()
}