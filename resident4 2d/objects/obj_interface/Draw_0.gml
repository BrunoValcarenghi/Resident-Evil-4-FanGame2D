// Mira a laser do Leon (somente nas armas com laser, mantendo o cursor ativo)
draw_mira_laser();

//vida interface
var _xvida = obj_cam.x + obj_cam.camw/2 - 86
var _yvida = obj_cam.y + obj_cam.camh/2 - 35

draw_vida_hud(_xvida, _yvida)

// Tela de coleta de item (estilo RE4 classico, reaproveitando base do draw_examine)
if (variable_global_exists("pickup_ativo") && global.pickup_ativo) {
	var _cam = view_camera[0];
	draw_pickup_modal(
		camera_get_view_x(_cam),
		camera_get_view_y(_cam),
		camera_get_view_width(_cam),
		camera_get_view_height(_cam)
	);
}
