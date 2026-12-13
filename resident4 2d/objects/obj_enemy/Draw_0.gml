// Flash vermelho ao tomar tiro
if (hit_flash > 0 && state != enemy_state.dead) {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, #b76051, image_alpha);
} else {
	draw_self();
}

// Botao para chutar
if (desenho_tecla_timer > 0.5) {
	draw_set_alpha(clamp(desenho_tecla_timer / 10, 0, 1));
	draw_sprite(spr_buttons, 3, x, y - desenho_tecla_timer);
	draw_set_alpha(1);
}
