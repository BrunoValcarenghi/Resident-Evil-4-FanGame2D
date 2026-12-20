// HUD fixo em 640x360 no Draw GUI (nao sofre zoom nem shake da camera)
draw_vida_hud(640 - 86, 360 - 35);

// Tela de coleta de item (estilo RE4 classico, sempre no tamanho correto mesmo com zoom)
if (variable_global_exists("pickup_ativo") && global.pickup_ativo) {
	draw_pickup_modal(0, 0, 640, 360);
}
