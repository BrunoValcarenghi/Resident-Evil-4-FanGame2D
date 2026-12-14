//Fullscreen
if keyboard_check_pressed(ord("F"))
{
	ini_open("save.sav")
	if window_get_fullscreen()
	{ 
		global.display = 0
		ini_write_real("game", "display", global.display)
		window_set_fullscreen(false);
	}
	else
	{	
		global.display = 1
		ini_write_real("game", "display", global.display)
		window_set_fullscreen(true);
	}
	ini_close()
}

// Atualiza tela de coleta de item (quando aberta, o jogo fica pausado)
atualizar_pickup_modal();

// Animacao suave (lerp) da barra de vida colorida (funciona no gameplay e no inventario)
if (variable_global_exists("hp") && variable_global_exists("hp_draw")) {
	if (abs(global.hp_draw - global.hp) < 2) {
		global.hp_draw = global.hp;
	} else {
		global.hp_draw = lerp(global.hp_draw, global.hp, 0.14);
	}
}
