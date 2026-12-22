// Mira a laser do Leon no mundo (somente nas armas com laser, mantendo o cursor ativo)
draw_mira_laser();

// Botao E flutuando acima da cerca quando o Leon pode pular (mesmo estilo do chute)
if (instance_exists(obj_player) && obj_player.vault_prompt_timer > 0.5) {
	draw_set_alpha(clamp(obj_player.vault_prompt_timer / 10, 0, 1));
	draw_sprite(spr_buttons, 3, obj_player.vault_prompt_x, obj_player.vault_prompt_y - obj_player.vault_prompt_timer);
	draw_set_alpha(1);
}
