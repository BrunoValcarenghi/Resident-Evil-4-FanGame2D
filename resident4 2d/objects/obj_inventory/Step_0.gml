if select_item = noone {
	
	if move = noone and combine = noone move_cursor()
	else move_cursor_2()
	
}

if move != noone or item_maleta2 = true maleta2 = true
else maleta2 = false

seleciona_itens()

confere_maleta2()