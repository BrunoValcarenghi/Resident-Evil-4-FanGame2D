// Flash vermelho ao tomar tiro
if (hit_flash > 0 && state != enemy_state.dead) {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, #b76051, image_alpha);
} else {
	draw_self();
}

// botao para bater
if (state = enemy_state.stagger) and distance_to_object(obj_player) < 10{
	
	if desenho_tecla_timer < 20 desenho_tecla_timer *= 1.1
	draw_set_alpha(desenho_tecla_timer/10)
	draw_sprite(spr_buttons, 3, x, y-desenho_tecla_timer)
	
	draw_set_alpha(1)
	
	if state != enemy_state.stagger desenho_tecla_timer = 0

}
else desenho_tecla_timer = .1