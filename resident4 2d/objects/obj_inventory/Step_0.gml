if select_item = noone {
	
	if move = noone and combine = noone move_cursor()
	else move_cursor_2()
	
}

if move != noone or item_maleta2 = true maleta2 = true
else maleta2 = false

seleciona_itens()

confere_maleta2()

if keyboard_check_pressed(vk_escape) and move = noone and combine = noone and select_item = noone{
	
	if audio_is_playing(sfx_open_inventory) audio_stop_sound(sfx_open_inventory)
	if item_maleta2 = true limpar_maleta2()
	room_goto(global.room_anterior)
	
}