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

// Vida estilo RE4 classico (salvar no futuro sistema de save)
global.hp_limit = 10; // limite maximo possivel do arco (com ervas amarelas)
global.hp_max = 5;    // vida maxima atual (barra branca)
global.hp = 5;        // vida atual (preenchimento verde/amarelo/vermelho)
global.ptas = 0;
global.equiped = 0;
global.equiped_slot = [0, 0];

if global.inventory = noone {
	zerar_inventario()
	inicial_inventario()
}