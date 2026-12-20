// Nao desenha drops de outros andares
if (variable_global_exists("andar") && andar != global.andar) {
	exit;
}

draw_set_alpha(alpha)
draw_sprite(spr_drop, 0, x, y)
draw_self()

draw_set_alpha(1)