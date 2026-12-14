global.inventory = noone

function zerar_inventario(){

	var _inv_size = global.maleta_size

	for(var i = 0; i < _inv_size[0] + _inv_size[2]; i++){
		for(var j = 0; j < _inv_size[1]; j++){
			global.inventory[i][j] = 0
		}
	}

	//show_message(global.inventory)

}

function inicial_inventario(){
	
	add_inventario_item(get_item("Handgun"))
	add_inventario_item(get_item("First Aid Spray"), [3, 0])
	add_inventario_item(get_item("Handgun Ammo"), [4, 0])
	global.inventory[4][0].ammo = 10
	
	add_inventario_item(get_item("Shotgun"))
	add_inventario_item(get_item("Green herb"))
	add_inventario_item(get_item("Green herb"))
	add_inventario_item(get_item("Green herb"))
	add_inventario_item(get_item("Yellow herb"))
	add_inventario_item(get_item("Red herb"))

}

function inicial_inventario_baguncado(){
	
	add_inventario_item(get_item("TMP Ammo"))
	add_inventario_item(get_item("Rifle Ammo"))
	add_inventario_item(get_item("Striker"))
	add_inventario_item(get_item("Mixed herbs"))
	global.inventory[0, 4].herb = [spr_mistura2, spr_mistura3, spr_mistura1]
	add_inventario_item(get_item("Hand Grenade"))
	
	add_inventario_item(get_item("Flash Grenade"))
	add_inventario_item(get_item("Incendiary Grenade"))

	add_inventario_item(get_item("Hand Grenade"))
	add_inventario_item(get_item("Incendiary Grenade"))
	add_inventario_item(get_item("Shotgun Shells"))
	add_inventario_item(get_item("Incendiary Grenade"), [2, 7], true)
	
	add_inventario_item(get_item("TMP"))
	add_inventario_item(get_item("Handgun Ammo"))
	add_inventario_item(get_item("Incendiary Grenade"), [3, 5], true)
	
	add_inventario_item(get_item("Magnum Ammo"))
	add_inventario_item(get_item("TMP Ammo"))
	
	add_inventario_item(get_item("Hand Grenade"))
	add_inventario_item(get_item("Rifle Ammo"))
	add_inventario_item(get_item("Mixed herbs"), [5, 5], true)
	global.inventory[5, 5].herb = [spr_mistura2, spr_mistura3, spr_mistura1]
	
	add_inventario_item(get_item("Incendiary Grenade"))
	add_inventario_item(get_item("Flash Grenade"))
	add_inventario_item(get_item("Handgun Ammo"), [6, 6], true)
	
	add_inventario_item(get_item("Blacktail"))
	add_inventario_item(get_item("Hand Grenade"))
	add_inventario_item(get_item("Shotgun Shells"), [7, 4], true)
	add_inventario_item(get_item("Flash Grenade"))
	
	add_inventario_item(get_item("Shotgun Shells"), [8, 2], true)
	add_inventario_item(get_item("Hand Grenade"))
	add_inventario_item(get_item("TMP Ammo"), [8, 6], true)
	
	add_inventario_item(get_item("Flash Grenade"))
	add_inventario_item(get_item("Magnum Ammo"), [9, 4], true)
	add_inventario_item(get_item("TMP Ammo"), [9, 6], true)
	
	add_inventario_item(get_item("Mixed herbs"), [10, 0], true)
	global.inventory[10, 0].herb = [spr_mistura2, spr_mistura3, spr_mistura1]
	add_inventario_item(get_item("Rifle (semi-auto)"), [10, 1], true)
	
	//linha vazia
	
	add_inventario_item(get_item("Handgun Ammo"))
	add_inventario_item(get_item("Shotgun Shells"))
	add_inventario_item(get_item("Magnum Ammo"), [12, 2], true)
	add_inventario_item(get_item("Rifle Ammo"), [12, 4], true)
	add_inventario_item(get_item("Flash Grenade"))
	
	add_inventario_item(get_item("Rifle Ammo"))
	add_inventario_item(get_item("Broken Butterfly"), [13, 3], true)
	add_inventario_item(get_item("Handgun Ammo"))
	
	add_inventario_item(get_item("Magnum Ammo"), [14, 0], true)
	
}

function draw_inventory_item(_slot, _x, _y){

	if is_struct(_slot) {
		
		draw_sprite_ext(_slot.spr, 0, _x + _slot.margin, _y, 1, 1, _slot.orientation, c_white, 1)
		
		//for mixed_herbs
		if variable_struct_exists(_slot, "herb") 
		and is_array(_slot.herb){
		
			for(var _i = array_length(_slot.herb)-1; _i >= 0; _i--){
				
				if _slot.orientation = 0{
				
					//draw_sprite(_slot.herb[_i], 0, _ow, _oh + sprite_get_height(_slot.spr) - _i*13)
					draw_sprite_ext(_slot.herb[_i], 0, _x + _slot.margin, _y + sprite_get_height(_slot.spr) - _i*13, 1, 1, _slot.orientation, c_white, 1)
					
				}
				else{
				
					draw_sprite_ext(_slot.herb[_i], 0, _x + _i*13, _y, 1, 1, _slot.orientation, c_white, 1)
				
				}
				
			}
	
		}
		else if variable_struct_exists(_slot, "ammo") {
		
			draw_set_valign(2)
			draw_set_halign(2)
			draw_set_font(f_menu)
			
			text_border_bw(_x + distance*_slot.size[0] - 5, _y+ distance*_slot.size[1] - 2, _slot.ammo)
			
		}
		
	}
}

function draw_grid(){
	
	for( i = 0; i < size[0] + size[2]; i++){
		for( j = 0; j < size[1]; j++){
				
			 _ow = ow + distance*i
			 _oh = oh + distance*j
			
			 _slot = global.inventory[i][j]
			
			_x = _ow
			if i >= size[0] _x = 510 + distance*(i-size[0])
			
			draw_inventory_item(_slot, _x, _oh)
			
			desenha_equip()
			desenha_cursor()
			//desenha_slot_ocupado()
		
		}
	}
	
}

function draw_interface(){
	
	draw_set_font(f_menu)
	draw_set_valign(0)
	draw_set_halign(0)
	_slot_cursor = global.inventory[cursor[0]][cursor[1]]
	if is_struct(_slot_cursor) text_border_bw(64, 310, _slot_cursor.nome)
	
	draw_set_halign(2)
	text_border_bw(625, 36, string_concat(global.ptas, " ptas"))
	
	draw_vida_hud(640 - 86, 360 - 35)
	
	draw_set_valign(1)
	draw_set_halign(0)
	draw_set_font(f_menu_menor)
	text_border_bw(90, 17, "Keys \n  Treasures")
	text_border_bw(185, 17, "Wepons \n  Recovery")
	text_border_bw(285, 17, "Map")
	text_border_bw(380, 17, "Files")
	text_border_bw(475, 17, "Exit")
	
	draw_set_valign(0)
	draw_set_halign(0)
	draw_set_font(f_menu)
	var _tamanho = 505
	var _options = ["Confirm", "Cancel", "Rotate"]
	
	if move != noone{
		
		var _size = 3
		
		for(var i = 0; i < _size; i ++){
			
			draw_sprite(spr_buttons, i, (_tamanho/(_size+1))*(i+1)-15, 347)
			text_border_bw((_tamanho/(_size+1))*(i+1), 338, _options[i])
		
		}
	
	}
	else if combine != noone or select_item != noone{
	
		var _size = 2
		
		for(var i = 0; i < _size; i ++){
			
			draw_sprite(spr_buttons, i, (_tamanho/(_size+1))*(i+1)-15, 347)
			text_border_bw((_tamanho/(_size+1))*(i+1), 338, _options[i])
		
		}
	
	}
	else if global.inventory[cursor[0]][cursor[1]] != 0{
	
		draw_sprite(spr_buttons, 0, (_tamanho/(1+1))*(0+1)-15, 347)
		text_border_bw((_tamanho/(1+1))*(0+1), 338, _options[0])
	
	}
	
}

function seleciona_itens(){

	if keyboard_check_pressed(vk_enter) 
	and move = noone
	and combine = noone
	and discard = noone
	and examine = noone
	and is_struct(global.inventory[cursor[0]][cursor[1]]){
		
		draw_timer = 10
		
		if select_item = noone and is_struct(global.inventory[cursor[0]][cursor[1]]){
			
			select_item = global.inventory[cursor[0]][cursor[1]]
			option = 0
			audio_play_sound(sfx_select, 10, 0)
			
		}
		else item_options()

	}
	
	if keyboard_check_pressed(vk_escape) {
		
		draw_timer = 10
		
		if select_item != noone {
			select_item = noone
		}
		if discard != noone{
			discard = noone
		}
	
	}

}

function draw_select_item(){
	
	draw_set_valign(0)
	draw_set_halign(0)
	
	if select_item != noone{
		
		var _slot = select_item
		
		var _xx = cursor_x + sprite_get_width(_slot.spr)
		
		if _slot.orientation != 0 _xx = cursor_x + sprite_get_height(_slot.spr)
		
		var _yy = array_length(_slot.options) * 18
		
		var _t = 90
		if draw_timer <= _t and discard = noone{
		
			_t = draw_timer
			draw_timer*=1.15
		
		}
		
		if cursor[0] > size[0]-1 _xx = cursor_x - _t
		
		draw_set_alpha(.8)
		draw_set_colour(c_black)
		draw_rectangle(_xx, cursor_y, _xx+_t, cursor_y + _yy + 10, 0) 
		
		if discard = noone draw_set_alpha((draw_timer-15)/90)
		else draw_set_alpha(1)
		for(var i = 0; i < array_length(_slot.options); i++){
			
			if i = option draw_set_colour(c_white)
			else draw_set_colour(c_gray)
			draw_text(_xx + 10, cursor_y + 5 + 18*i, _slot.options[i])
		
		}
		draw_set_alpha(1)
		
		if discard = noone{
			if keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W")) {
				
				audio_play_sound(sfx_cursor_in_select, 10, 0)
				if option <= 0 option = array_length(_slot.options)-1
				else option --

			}
			if keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S")) {
				
				audio_play_sound(sfx_cursor_in_select, 10, 0)
				if option >= array_length(_slot.options)-1 option = 0
				else option ++
			
			}
		}
	
	}
	
	draw_set_alpha(1)

}

function draw_maleta_secundaria(){
	
	draw_set_colour(#574749)
	draw_set_alpha(.9)
	draw_rectangle(505, oh, 515 + distance * size[2], oh + distance * size[1], 0)
	
	
	draw_set_colour(#9a8c7a)
	draw_set_alpha(.4)

	for(var i = size[0]; i < size[0] + size[2]; i++){
		for(var j = 0; j < size[1]; j++){
			
			_ow = 510 + distance*(i-size[0])
			_oh = oh + distance*j
			draw_rectangle(_ow+1, _oh+1, _ow+cel, _oh+cel, 0)
			
		}
	}
	
	draw_set_alpha(1)

}

function remove_item(_item, _x = cursor[0], _y = cursor[1]){
	
	audio_play_sound(sfx_confirm, 10, 0)
	for(var i = _x; i < _x + _item.size[0]; i++){
		for(var j = _y; j < _y + _item.size[1]; j++){
			global.inventory[i][j] = 0
		}
	}

}

//falta use
function item_options(){
	
	io_clear()
	switch select_item.options[option]{
		
		case "Move": 
				
				audio_play_sound(sfx_confirm, 10, 0)
				_rotate = false
				
				move = global.inventory[cursor[0]][cursor[1]]
				
				old_x = cursor[0]
				old_y = cursor[1]
				
				//global.inventory[cursor[0]][cursor[1]] = 0
	
				remove_item(move, old_x, old_y)
			
			break;
		
		case "Equip": 
			
			audio_play_sound(sfx_equip, 10, 0)
			
			for(var i = 0; i < array_length(global.itens); i++){
			
				if global.inventory[cursor[0]][cursor[1]].nome = global.itens[i].nome{
					global.equiped = i
					global.equiped_slot = [cursor[0], cursor[1]]
					break;
				}
			
			}
			
			break;
		
		case "Use": 
			
			if select_item.type = "heal"{
				
				var _tem_amarela = (variable_struct_exists(select_item, "herb")
					and is_array(select_item.herb)
					and array_contains(select_item.herb, spr_mistura2))
				
				var _pode_aumentar_max = (_tem_amarela and global.hp_max < global.hp_limit)
				var _pode_curar = (global.hp < global.hp_max)
				
				if !_pode_curar and !_pode_aumentar_max {
					audio_play_sound(sfx_erro, 10, 0)
				} else {
					
					// Cada Erva Amarela combinada aumenta 60 HP (0.25 barra) ate 2400 HP (10 barras)
					if _pode_aumentar_max {
						global.hp_max = min(global.hp_max + 60, global.hp_limit)
					}
					
					var _cura = select_item.heal
					if variable_struct_exists(select_item, "herb") and is_array(select_item.herb) {
						_cura = calcular_cura_ervas(select_item.herb)
					}
					
					global.hp = min(global.hp + _cura, global.hp_max)
					
					audio_play_sound(sfx_equip, 10, 0)
					
					remove_item(select_item)
					
				}
			
			}
			
			break;
		
		case "Combine": 
			
			combine = global.inventory[cursor[0]][cursor[1]]
			
			old_x = cursor[0]
			old_y = cursor[1]
			
			remove_item(combine, old_x, old_y)
			
			break;
		
		case "Examine": 
			
			audio_play_sound(sfx_select, 10, 0)
			examine = global.inventory[cursor[0]][cursor[1]]
			
			break;

		
		case "Discard": 
			
			audio_play_sound(sfx_discart, 10, 0)
			discard = global.inventory[cursor[0]][cursor[1]]
			_option_discard = false
			exit //para nao pegar o select_item noone
		
	}
	
	select_item = noone

}

function draw_discard(){
	
	if discard = noone exit
	
	var _slot = select_item
		
	var _xx = cursor_x + sprite_get_width(_slot.spr)
	if _slot.orientation != 0 _xx = cursor_x + sprite_get_height(_slot.spr)
	
	var _position = array_get_index(_slot.options, "Discard")
	
	var _yy = cursor_y + 8 + 18 * _position
	
	var _t = 70
	if draw_timer <= _t{
	
		_t = draw_timer
		draw_timer*=1.1
	
	}
	
	var _distance = 92
	var _distance2 = 97
	var _distance3 = 132
	
	if cursor[0] > size[0]-1 {
		_xx = cursor_x - _t
		_distance = -92
		_distance2 = -50
		_distance3 = -85
	}
	
	draw_set_alpha(.8)
	draw_set_colour(c_black)
	draw_rectangle(_xx+_distance, _yy, _xx+_distance+_t, _yy + 18, 0) 
	
	var _cor_sim = c_gray
	var _cor_nao = c_white
	if _option_discard{
	
		_cor_sim = c_white
		_cor_nao = c_gray
	
	}
	
	if keyboard_check_pressed(vk_left) or keyboard_check_pressed(vk_right)
	or keyboard_check_pressed(ord("A")) or keyboard_check_pressed(ord("D")){
		audio_play_sound(sfx_cursor_in_select, 10, 0)
		_option_discard = !_option_discard
	}
	
	draw_set_alpha((draw_timer-10)/70)
	draw_set_colour(_cor_sim)
	draw_text(_xx + _distance2, _yy - 2, "Yes")
	draw_set_colour(_cor_nao)
	draw_text(_xx + _distance3, _yy - 2, "No")
	
	draw_set_alpha(1)
	
	if keyboard_check_pressed(vk_enter){
	
		if _option_discard {
			remove_item(discard)
			validar_arma_equipada()
		}
		else audio_play_sound(sfx_select, 10, 0)
		
		select_item = noone
		discard = noone
	
	}

}

function draw_examine(){
	
	if examine = noone exit
	
	draw_set_colour(#574749)
	draw_set_alpha(.5)
	draw_rectangle(0, 0, room_width, room_height, 0)
	draw_set_colour(c_black)
	draw_set_alpha(.5)
	draw_rectangle(0, 0, room_width, room_height, 0)
		
	draw_set_alpha(1)
	
	if examine.type = "weapon"{
		
		draw_set_colour(#6d574f)
		draw_rectangle(0, room_height/3 * 2 - 48, room_width, room_height/3 * 2 - 56, 0)
		draw_set_colour(#8a6f5b)
		draw_rectangle(0, room_height/3 * 2 - 50, room_width, room_height/3 * 2 - 54, 0)
		
		draw_set_colour(#49343d)
		draw_rectangle(0, room_height/3 * 2 - 48, room_width, room_height, 0)
		
		var _stats =[
		
			"Firepower",
			"Firing Speed",
			"Reload Speed",
			"Capacity"
		
		]
		
		
		draw_set_valign(0)
		
		for(var _i = 0; _i < 4; _i++){
			
			draw_set_halign(0)
			
			var _x = 20 + _i*150
			var _y = room_height/3 * 2

			text_border_bw(_x, _y - 48, _stats[_i])
			text_border_bw(_x, _y - 31, "Lv")
			
			for(var _j = 0; _j < array_length(examine.upgrades[_i].niveis); _j++){
			
				if _j <= examine.upgrades[_i].lvl draw_set_colour(#92868b)
				else draw_set_colour(#625467)
				
				draw_rectangle((_x+23)+_j*13, _y-23, (_x+33)+_j*13, _y-17, 0)
			
			}
			
			draw_set_halign(2)
			text_border_bw(5 + (_i+1)*150, _y - 31, examine.upgrades[_i].niveis[examine.upgrades[_i].lvl].value )
		
		}
	
	}
	
	draw_set_colour(#49343d)
	draw_rectangle(0, room_height/3 * 2, room_width, room_height, 0)
	
	draw_set_colour(#6d574f)
	draw_rectangle(0, room_height/3 * 2, room_width, room_height/3 * 2 - 10, 0)
	draw_set_colour(#8a6f5b)
	draw_rectangle(0, room_height/3 * 2 - 2, room_width, room_height/3 * 2 - 8, 0)
	
	draw_set_colour(#6d574f)
	draw_rectangle(0, room_height - 10, room_width, room_height, 0)
	draw_set_colour(#8a6f5b)
	draw_rectangle(0, room_height - 8, room_width, room_height - 3, 0)
	
	draw_set_valign(0)
	draw_set_halign(0)
	
	text_border_bw(80, room_height/3 * 2 + 5, examine.nome)
	text_border_bw(70, room_height/3 * 2 + 23, examine.desc)
	
	var _tamanho = 1.5
	
	draw_sprite_ext(
		examine.spr, 
		0, 
		room_width/2 - sprite_get_width(examine.spr)*_tamanho/2, 
		room_height/3 - sprite_get_height(examine.spr)*_tamanho/2,
		_tamanho,
		_tamanho,
		0,
		c_white,
		1
	)
	
	if keyboard_check_pressed(vk_enter) or keyboard_check_pressed(vk_escape) {
		audio_play_sound(sfx_confirm, 10, 0)
		examine = noone
	}
	
}

function move_item(){
	if move != noone {
		
		var _ocupado = false
		for(var i = cursor[0]; i < cursor[0] + move.size[0]; i++){
			for(var j = cursor[1]; j < cursor[1] + move.size[1]; j++){
				if global.inventory[i][j] != 0 _ocupado = true
			}
		}
	
		if !_ocupado {
			
			if keyboard_check_pressed(vk_enter) {
				audio_play_sound(sfx_confirm, 10, 0)
				add_inventario_item(move, [cursor[0], cursor[1]])
				
				// Se moveu o item equipado, acompanha o novo slot dele!
				if (is_array(global.equiped_slot)
				and global.equiped_slot[0] == old_x
				and global.equiped_slot[1] == old_y) {
					global.equiped_slot = [cursor[0], cursor[1]]
				}
				
				move = noone
				exit;
			}
			draw_set_colour(c_green)
		
		}
		else{
			
			if keyboard_check_pressed(vk_enter) audio_play_sound(sfx_erro, 10, 0)
			draw_set_colour(c_red)
		
		}
		
		var _x = cursor[0]*distance + ow
		if cursor[0] >= size[0] _x = 510 + distance*(cursor[0]-size[0])
		
		draw_set_alpha(.3)
		draw_rectangle(
			_x - 1,
			cursor[1]*distance + oh - 1, 
			_x + move.size[0]*distance - 2, 
			cursor[1]*distance + oh + move.size[1]*distance - 2, 
			0
		)
		draw_set_alpha(1)
		
		draw_inventory_item(move, _x, cursor[1]*distance + oh - 15)
		//draw_sprite_ext(move.spr, 0, cursor[0]*distance + ow + move.margin, cursor[1]*distance + oh - 15, 1, 1, move.orientation, c_white, 1)
		//draw_sprite(move.spr, 0, cursor[0]*distance + ow -3, cursor[1]*distance + oh - 15)
		
		if keyboard_check_pressed(vk_backspace) {
			rotate()
		}
		
		if keyboard_check_pressed(vk_escape) {
			
			if _rotate rotate(move, true)
			add_inventario_item(move, [old_x, old_y])
			move = noone
			cursor[0] = old_x
			cursor[1] = old_y
			exit
		}
		
	}
	
}

//falta combinar partes das armas
function combine_item(){

	if combine != noone {
		
		if keyboard_check_pressed(vk_escape) {
			add_inventario_item(combine, [old_x, old_y])
			combine = noone
			cursor[0] = old_x
			cursor[1] = old_y
			audio_play_sound(sfx_confirm, 10, 0)
			exit
		}
	
		var _ocupado = false
		for(var i = cursor[0]; i < cursor[0] + combine.size[0]; i++){
			for(var j = cursor[1]; j < cursor[1] + combine.size[1]; j++){
				if global.inventory[i][j] != 0 _ocupado = true
			}
		}
		
		draw_set_colour(c_red)
		
		//herbs
		if variable_struct_exists(combine, "herb"){
			
			if _ocupado 
			and is_struct(global.inventory[cursor[0], cursor[1]]) 
			and variable_struct_exists(global.inventory[cursor[0], cursor[1]], "herb")
			and array_length(global.inventory[cursor[0], cursor[1]].herb) < 3{
				
				//só pode misturar se for
				
				//cores diferentes
				//ou
				//todas verdes
				
				if !(
					combine.herb != spr_mistura1 
					and global.inventory[cursor[0], cursor[1]].herb = combine.herb
				)
				and !(
					combine.herb != spr_mistura1 
					and is_array(global.inventory[cursor[0], cursor[1]].herb) 
					and array_contains(global.inventory[cursor[0], cursor[1]].herb, combine.herb)
				)
				and !(
					combine.herb = spr_mistura1
					and is_array(global.inventory[cursor[0], cursor[1]].herb)
					and array_contains(global.inventory[cursor[0], cursor[1]].herb, spr_mistura1)
					and (
						array_contains(global.inventory[cursor[0], cursor[1]].herb, spr_mistura2)
						or array_contains(global.inventory[cursor[0], cursor[1]].herb, spr_mistura3)
					)
				)
				and !(
					
					combine.herb != spr_mistura1
					and is_array(global.inventory[cursor[0], cursor[1]].herb)
					and array_contains(global.inventory[cursor[0], cursor[1]].herb, spr_mistura1)
					and array_count(global.inventory[cursor[0], cursor[1]].herb, spr_mistura1) = 2
				
				){
				
					draw_set_colour(c_green)
				
					if keyboard_check_pressed(vk_enter) {
						
						audio_play_sound(sfx_confirm, 10, 0)
						//show_message(global.inventory[cursor[0], cursor[1]].herb)
					
						var m1 = combine
						var m2 = global.inventory[cursor[0], cursor[1]]
					
						if !is_array(global.inventory[cursor[0], cursor[1]].herb){
						
							add_inventario_item(get_item("Mixed herbs"), [cursor[0], cursor[1]])
							global.inventory[cursor[0], cursor[1]].herb = [m1.herb, m2.herb]
						
						}
						else{
						
							array_push(m2.herb, m1.herb)
					
						}
					
						if array_contains(global.inventory[cursor[0], cursor[1]].herb, spr_mistura1)
						and !array_contains(global.inventory[cursor[0], cursor[1]].options, "Use")
							array_insert(global.inventory[cursor[0], cursor[1]].options, 1, "Use")
							
						global.inventory[cursor[0], cursor[1]].heal = calcular_cura_ervas(global.inventory[cursor[0], cursor[1]].herb)
						global.inventory[cursor[0], cursor[1]].sell_price = calcular_preco_ervas(global.inventory[cursor[0], cursor[1]].herb)
							
						combine = noone
						exit
						
					}
				}
		
			}
			
		}
		else if combine.type = "ammo"{
		
			if _ocupado 
			and is_struct(global.inventory[cursor[0], cursor[1]]) 
			and global.inventory[cursor[0], cursor[1]].nome = combine.nome{
				
				if global.inventory[cursor[0], cursor[1]].ammo != global.inventory[cursor[0], cursor[1]].capacity{
				
					draw_set_colour(c_green)
				
					if keyboard_check_pressed(vk_enter) {
						
						audio_play_sound(sfx_confirm, 10, 0)
						
						var a1 = global.inventory[cursor[0], cursor[1]].ammo
						global.inventory[cursor[0], cursor[1]].ammo = combine.ammo 

						add_inventario_item(combine, [old_x, old_y])
						global.inventory[old_x, old_y].ammo = a1
					
						combine = noone
						exit
					
					}
				}
				
			}
		
		}
		
		if keyboard_check_pressed(vk_enter){
		
			audio_play_sound(sfx_erro, 10, 0)
		
		}
		
		draw_set_alpha(.3)
		draw_rectangle(
			cursor[0]*distance + ow - 1,
			cursor[1]*distance + oh - 1, 
			cursor[0]*distance + ow + combine.size[0]*distance - 2, 
			cursor[1]*distance + oh + combine.size[1]*distance - 2, 
			0
		)
		draw_set_alpha(1)
		//draw_sprite(combine.spr, 0, cursor[0]*distance + ow -3, cursor[1]*distance + oh - 15)
		draw_inventory_item(combine, cursor[0]*distance + ow -3, cursor[1]*distance + oh - 15)
		
	}
	
}

function desenha_cursor(){
	
	if move = noone and combine = noone{
	
		draw_set_colour(c_yellow)
		if (cursor[0] = i and cursor[1] = j)
		or is_array(_slot) and (_slot[0] = cursor[0] and _slot[1] = cursor[1]){
			draw_set_alpha(.15)
			
			draw_rectangle(_x, _oh, _x+cel+2, _oh+cel+2, 0)
		
			if (cursor[0] = i and cursor[1] = j){
				cursor_x = _x-1
				cursor_y = _oh-1
			}
		}
		
	}
	draw_set_alpha(1)
	
}

function desenha_equip(){

	draw_set_font(f_menu)
	draw_set_halign(0)
	draw_set_valign(0)
	
	if is_array(global.equiped_slot)
	and is_struct(_slot)
	and i == global.equiped_slot[0]
	and j == global.equiped_slot[1]{
		
		draw_set_alpha(1)
		text_border_bw(_x+5, _oh+3, "E")
		
		draw_set_alpha(.15)
		draw_set_colour(c_white)
		draw_rectangle(_x, _oh, _x+distance*_slot.size[0]-1, _oh+distance*+_slot.size[1]-1, 0)
		
	}

	draw_set_alpha(1)

}

function desenha_slot_ocupado(){

	draw_set_colour(c_green)
	if _slot != 0 draw_set_alpha(.1)
	else draw_set_alpha(0)
	draw_rectangle(_ow, _oh, _ow+cel, _oh+cel, 0)
	draw_set_alpha(1)
	//draw_text(_ow, _oh, global.inventory[i][j])
	
}

function add_inventario_item(_item_global, _slot = noone, rotacionar = false){
	
	var _inv_size = global.maleta_size
	var _item = variable_clone(_item_global)
	
	if rotacionar rotate(_item)
	
	var _size = _item.size
	var _foi_maleta2 = false
	
	if _slot = noone{
		
		// 0) Se for municao, tenta juntar nos stacks ja existentes na maleta principal
		if _item.type = "ammo"{
			for(var i = 0; i < _inv_size[0]; i++){
				for(var j = 0; j < _inv_size[1]; j++){
					var _atual = global.inventory[i][j]
					if is_struct(_atual)
					and _atual.type = "ammo"
					and _atual.nome = _item.nome
					and _atual.ammo < _atual.capacity{
						var _espaco = _atual.capacity - _atual.ammo
						var _colocar = min(_espaco, _item.ammo)
						_atual.ammo += _colocar
						_item.ammo -= _colocar
						
						if _item.ammo <= 0 return 1
					}
				}
			}
		}
		
		var _ocupado = false
		
		// 1) Tenta encaixar na maleta principal
		for(var i = 0; i < _inv_size[0]; i++){
			for(var j = 0; j < _inv_size[1]; j++){
				
				_ocupado = false
				
				for(var ii = i; ii < i + _size[0]; ii++){
					for(var jj = j; jj < j + _size[1]; jj++){
						
						if jj >= _inv_size[1] or ii >= _inv_size[0]{
							_ocupado = true
							break			
						}

						if global.inventory[ii][jj] != 0 _ocupado = true
						
						if _ocupado break
					
					}
					if _ocupado break
				}
				
				if !_ocupado{
				
					_slot = [i, j]
					break
				
				}
				
			}
			if !_ocupado break
		}
		
		// 2) Se nao couber na principal, tenta na maleta secundaria (maleta2)
		if _slot = noone{
			
			for(var i = _inv_size[0]; i < _inv_size[0] + _inv_size[2]; i++){
				for(var j = 0; j < _inv_size[1]; j++){
					
					_ocupado = false
					
					for(var ii = i; ii < i + _size[0]; ii++){
						for(var jj = j; jj < j + _size[1]; jj++){
							
							if jj >= _inv_size[1] or ii >= _inv_size[0] + _inv_size[2]{
								_ocupado = true
								break
							}
							
							if global.inventory[ii][jj] != 0 _ocupado = true
							
							if _ocupado break
						
						}
						if _ocupado break
					}
					
					if !_ocupado{
						_slot = [i, j]
						_foi_maleta2 = true
						break
					}
					
				}
				if !_ocupado break
			}
			
		}
	
	}
	
	// Nao coube nem na principal nem na secundaria
	if _slot = noone return 0
	
	for(var i = _slot[0]; i < _slot[0]+_size[0]; i++){
		for(var j = _slot[1]; j < _slot[1]+_size[1]; j++){
			global.inventory[i][j] = [_slot[0], _slot[1]]
		}
	}

	global.inventory[_slot[0]][_slot[1]] = _item
	
	return _foi_maleta2 ? 2 : 1

}

function move_cursor_2(){
	
	audio_cursor()
	
	var _slot = move
	if combine != noone _slot = combine
	
	if keyboard_check_pressed(vk_left) or keyboard_check_pressed(ord("A")){
	
		if cursor[0] > 0 cursor[0]--
		while (cursor[0] + _slot.size[0] > size[0]
		and cursor[0] < size[0]){
				cursor[0]--
		}
	
	}
	if keyboard_check_pressed(vk_right) or keyboard_check_pressed(ord("D")){
		
		var _size = size[0]
		if move != noone and _slot.size[0] < 5 _size = size[0]+size[2]
		
		if (cursor[0] + _slot.size[0] = size[0] 
		and move != noone
		and cursor[0] + _slot.size[0] + _slot.size[0] < _size){
			cursor[0] = size[0]
		}
		else if cursor[0] + _slot.size[0] < _size cursor[0]++
			
	}
	
	if keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W")){
	
		if cursor[1] > 0 cursor[1]--
	
	}
	if keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S")){
		
		if cursor[1] + _slot.size[1] < size[1]{
			if cursor[1] < size[1]-1 cursor[1]++
			else if cursor[1] = size[1]-1 cursor[1] = 0
		}
	
	}

}

function move_cursor(){
	
	audio_cursor()
	
	var _ow = cursor[0]
	var _oh = cursor[1]

	var _size = size[0]
	if maleta2 _size += size[2]

	if keyboard_check_pressed(vk_left) or keyboard_check_pressed(ord("A")){
	
		if cursor[0] > 0 {
			cursor[0]--
			if is_array(global.inventory[cursor[0]][cursor[1]]) {
				var _yy = global.inventory[cursor[0]][cursor[1]][1]
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
				cursor[1] = _yy
			}
		}
		else if cursor[0] = 0{
			
			cursor[0] = _size-1
			if (is_array(global.inventory[cursor[0]][cursor[1]])){
				var _yy = global.inventory[cursor[0]][cursor[1]][1]
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
				cursor[1] = _yy
			}
			
		}
	
	}
	if keyboard_check_pressed(vk_right) or keyboard_check_pressed(ord("D")){
	
		if cursor[0] < _size-1 {
			
			if (is_array(global.inventory[cursor[0]+1][cursor[1]]))
			and global.inventory[cursor[0]+1][cursor[1]][0] = cursor[0]{
				
				cursor[0]++
				while(is_array(global.inventory[cursor[0]][cursor[1]])) 
				and global.inventory[cursor[0]][cursor[1]][0] = _ow
				and global.inventory[cursor[0]][cursor[1]][1] = _oh{
					
					cursor[0]++
					if cursor[0] = _size cursor[0] = 0
					
				}
			}
			else cursor[0]++
			if (is_array(global.inventory[cursor[0]][cursor[1]])){
				cursor[1] = global.inventory[cursor[0]][cursor[1]][1]
			}
			
		}
		else if cursor[0] = _size-1 {
			cursor[0] = 0
			if (is_array(global.inventory[cursor[0]][cursor[1]])){
				cursor[1] = global.inventory[cursor[0]][cursor[1]][1]
			}
		}
	
	}
	
	if keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W")){
	
		if cursor[1] > 0 {
			cursor[1]--
			if is_array(global.inventory[cursor[0]][cursor[1]]) {
				var _yy = global.inventory[cursor[0]][cursor[1]][1]
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
				cursor[1] = _yy
			}
		}
		else if cursor[1] = 0 {
			
			cursor[1] = size[1]-1
			if is_array(global.inventory[cursor[0]][cursor[1]]) {
				var _yy = global.inventory[cursor[0]][cursor[1]][1]
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
				cursor[1] = _yy
			}
		}
	}
	if keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S")){
	
		if cursor[1] < size[1]-1 {
			
			if (is_array(global.inventory[cursor[0]][cursor[1]+1]))
			and global.inventory[cursor[0]][cursor[1]+1][1] = cursor[1]{
				
				cursor[1]++
				while is_array(global.inventory[cursor[0]][cursor[1]])
				and global.inventory[cursor[0]][cursor[1]][0] = _ow
				and global.inventory[cursor[0]][cursor[1]][1] = _oh{
					
					cursor[1]++
					if cursor[1] = size[1] cursor[1] = 0
					
				}
			}
			else cursor[1]++
			if (is_array(global.inventory[cursor[0]][cursor[1]])){
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
			}
			
		}
		else if cursor[1] = size[1]-1 {
			cursor[1] = 0
			if (is_array(global.inventory[cursor[0]][cursor[1]])){
				cursor[0] = global.inventory[cursor[0]][cursor[1]][0]
			}
		}
	
	}

}
	
function rotate(_slot = move, _cancel = false){
	
	if cursor[0] + _slot.size[1] > size[0]
	or cursor[1] + _slot.size[0] > size[1] {
		audio_play_sound(sfx_erro, 10, 0)
		if !_cancel exit
	}
	
	audio_play_sound(sfx_confirm, 10, 0)
	
	_rotate = !_rotate
	
	if _slot.orientation = 0  {
		_slot.orientation = 270
		_slot.margin = sprite_get_height(_slot.spr)
	}
	else {
		_slot.orientation = 0
		_slot.margin = 0
	}
	
	var _ys = _slot.size[1]
	_slot.size[1] =  _slot.size[0]
	_slot.size[0] =  _ys

}
	
function confere_maleta2(){
	
	for(var i = size[0]; i < size[0] + size[2]; i++){
		for(var j = 0; j < size[1]; j++){
			if global.inventory[i][j] != 0 {
				item_maleta2=true
				exit
			}
		}
	}
	
	item_maleta2=false

}

function limpar_maleta2(){
	
	var _inv_size = global.maleta_size
	
	for(var i = _inv_size[0]; i < _inv_size[0] + _inv_size[2]; i++){
		for(var j = 0; j < _inv_size[1]; j++){
			global.inventory[i][j] = 0
		}
	}
	
	item_maleta2 = false
	validar_arma_equipada()

}

// Retorna o struct da arma/item atualmente equipado (ou noone se nao houver)
function get_equipped_weapon(){
	if (!variable_global_exists("equiped_slot") || !is_array(global.equiped_slot)) return noone;
	if (!variable_global_exists("inventory") || global.inventory == noone) return noone;
	
	var _ex = global.equiped_slot[0];
	var _ey = global.equiped_slot[1];
	var _inv_size = global.maleta_size;
	
	if (_ex < 0 || _ex >= _inv_size[0] + _inv_size[2] || _ey < 0 || _ey >= _inv_size[1]) return noone;
	
	var _item = global.inventory[_ex][_ey];
	return is_struct(_item) ? _item : noone;
}

// Garante que global.equiped e global.equiped_slot apontam para um item valido na maleta principal
// (se a arma equipada foi descartada ou perdida na maleta2, equipa automaticamente outra arma se existir)
function validar_arma_equipada(){
	var _inv_size = global.maleta_size;
	
	if (is_array(global.equiped_slot)) {
		var _ex = global.equiped_slot[0];
		var _ey = global.equiped_slot[1];
		if (_ex >= 0 && _ex < _inv_size[0] && _ey >= 0 && _ey < _inv_size[1]) {
			var _atual = global.inventory[_ex][_ey];
			if (is_struct(_atual) && (_atual.type == "weapon" || _atual.type == "granades")) {
				// Garante que global.equiped bate com o indice da arma em global.itens
				for (var k = 0; k < array_length(global.itens); k++) {
					if (global.itens[k].nome == _atual.nome) {
						global.equiped = k;
						break;
					}
				}
				exit;
			}
		}
	}
	
	// Arma equipada nao existe mais na maleta principal: procura outra arma para equipar
	for (var _i = 0; _i < _inv_size[0]; _i++) {
		for (var _j = 0; _j < _inv_size[1]; _j++) {
			var _slot_item = global.inventory[_i][_j];
			if (is_struct(_slot_item) && _slot_item.type == "weapon") {
				global.equiped_slot = [_i, _j];
				for (var k = 0; k < array_length(global.itens); k++) {
					if (global.itens[k].nome == _slot_item.nome) {
						global.equiped = k;
						break;
					}
				}
				exit;
			}
		}
	}
	
	// Nenhuma arma na maleta
	global.equiped = noone;
	global.equiped_slot = noone;
}

// Verifica se existe ao menos 1 bala reserva na maleta principal para a arma informada
function tem_municao_reserva(_weapon){
	if (!is_struct(_weapon)) return false;
	if (!variable_struct_exists(_weapon, "ammo_type") || _weapon.ammo_type == noone) return false;
	if (!variable_global_exists("inventory") || global.inventory == noone) return false;
	
	var _inv_size = global.maleta_size;
	for (var _i = 0; _i < _inv_size[0]; _i++) {
		for (var _j = 0; _j < _inv_size[1]; _j++) {
			var _s = global.inventory[_i][_j];
			if (is_struct(_s) && _s.type == "ammo" && _s.nome == _weapon.ammo_type && _s.ammo > 0) {
				return true;
			}
		}
	}
	return false;
}

// Puxa municao da maleta principal para encher o pente da arma (priorizando caixas menores/parciais primeiro)
function consumir_municao_para_recarga(_weapon){
	if (!is_struct(_weapon)) return 0;
	if (!variable_struct_exists(_weapon, "ammo_type") || _weapon.ammo_type == noone) return 0;
	if (!variable_global_exists("inventory") || global.inventory == noone) return 0;
	
	var _cap = get_weapon_stat(_weapon, 3);
	if (_cap <= 0) _cap = _weapon.capacity;
	_weapon.capacity = _cap;
	
	var _falta = _cap - _weapon.ammo;
	if (_falta <= 0) return 0;
	
	var _inv_size = global.maleta_size;
	var _carregado = 0;
	
	// Loop ate encher o pente ou acabar as caixas dessa municao na maleta
	while (_falta > 0) {
		var _best_x = -1;
		var _best_y = -1;
		var _best_ammo = 999999;
		
		// Procura a caixa com MENOS balas primeiro (libera espaco na maleta mais rapido!)
		for (var _i = 0; _i < _inv_size[0]; _i++) {
			for (var _j = 0; _j < _inv_size[1]; _j++) {
				var _s = global.inventory[_i][_j];
				if (is_struct(_s) && _s.type == "ammo" && _s.nome == _weapon.ammo_type && _s.ammo > 0) {
					if (_s.ammo < _best_ammo) {
						_best_ammo = _s.ammo;
						_best_x = _i;
						_best_y = _j;
					}
				}
			}
		}
		
		if (_best_x == -1) break; // acabou a municao reserva
		
		var _box = global.inventory[_best_x][_best_y];
		var _pegar = min(_falta, _box.ammo);
		_weapon.ammo += _pegar;
		_box.ammo -= _pegar;
		_falta -= _pegar;
		_carregado += _pegar;
		
		// Se a caixa zerou, remove da maleta (sem tocar som de confirmacao)
		if (_box.ammo <= 0) {
			for (var _rx = _best_x; _rx < _best_x + _box.size[0]; _rx++) {
				for (var _ry = _best_y; _ry < _best_y + _box.size[1]; _ry++) {
					global.inventory[_rx][_ry] = 0;
				}
			}
		}
	}
	
	return _carregado;
}

function audio_cursor(){

	if keyboard_check_pressed(vk_left) or keyboard_check_pressed(ord("A"))
	or keyboard_check_pressed(vk_right) or keyboard_check_pressed(ord("D"))
	or keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S"))
	or keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W")){
	
		audio_play_sound(sfx_cursor, 10, 0)
	
	}

}

function draw_vida_hud(_xvida, _yvida){
	
	// 1) Fundo dos blocos da vida
	draw_sprite(spr_vida_fundo, 0, _xvida, _yvida)
	
	// 2) Arco colorido da vida atual (usa hp_draw suavizado por lerp no obj_game; limite maximo e instantaneo)
	var _hp_val   = variable_global_exists("hp_draw") ? global.hp_draw : global.hp
	var _hp_limit = max(global.hp_limit, 1)
	var _hp_max   = clamp(global.hp_max, 1, _hp_limit)
	var _hp       = clamp(_hp_val, 0, _hp_max)
	
	var _ratio_hp  = _hp / _hp_limit
	var _ratio_max = _hp_max / _hp_limit
	
	var _r_inner = 21
	var _r_outer = 30
	var _start_ang = 0
	var _total_sweep = 270
	var _steps = 40
	
	// Paleta do jogo com faixas exatas do RE4 classico (2005):
	// Verde (> 800 HP / ~3.33 barras) | Amarelo (<= 800 HP) | Vermelho (<= 400 HP / ~1.66 barras)
	var _hp_col = #7b7e63
	if (_hp <= 400) {
		_hp_col = #96514b
	} else if (_hp <= 800) {
		_hp_col = #cba77a
	}
	
	if (_ratio_hp > 0) {
		var _segs = max(4, ceil(_steps * _ratio_hp))
		var _sweep = _total_sweep * _ratio_hp
		draw_primitive_begin(pr_trianglestrip)
		for (var i = 0; i <= _segs; i++) {
			var _a = _start_ang - (_sweep * (i / _segs))
			draw_vertex_color(_xvida + lengthdir_x(_r_outer, _a), _yvida + lengthdir_y(_r_outer, _a), _hp_col, 1)
			draw_vertex_color(_xvida + lengthdir_x(_r_inner, _a), _yvida + lengthdir_y(_r_inner, _a), _hp_col, 1)
		}
		draw_primitive_end()
	}
	
	// 3) Moldura e divisorias por cima do arco
	draw_sprite(spr_vida, 0, _xvida, _yvida)
	
	// 4) Barrinha branca (spr_vida_barra) POR CIMA da moldura marcando a vida maxima (global.hp_max)
	draw_vida_marcador(spr_vida_barra, _xvida, _yvida, _ratio_max, _total_sweep)
	
	// 5) Nome "Leon" na aba (igual no gameplay e no inventario)
	draw_set_font(f_menu)
	draw_set_valign(0)
	draw_set_halign(0)
	text_border_bw(_xvida + 31, _yvida + 8, "Leon")
	
	// 6) Municao da arma equipada no centro
	var _weapon = get_equipped_weapon()
	if (is_struct(_weapon) and variable_struct_exists(_weapon, "ammo")) {
		draw_set_font(f_digital)
		draw_set_halign(1)
		draw_set_valign(1)
		draw_set_colour(#7a6d79)
		draw_text(_xvida, _yvida, _weapon.ammo)
	}
	
	draw_set_colour(c_white)
}

function calcular_cura_ervas(_herbs){
	// Valores exatos do Resident Evil 4 (2005):
	// G = 600 | G+G = 1300 | G+G+G = 2400 (Full) | G+R = 2400 (Full) | G+Y = 600 (+60 max) | G+R+Y = 2400 (+60 max)
	var _verdes   = array_count(_herbs, spr_mistura1)
	var _tem_verm = array_contains(_herbs, spr_mistura3)
	
	if (_verdes <= 0) return 0
	if (_tem_verm || _verdes >= 3) return 2400
	if (_verdes == 2) return 1300
	return 600
}

function draw_vida_marcador(_spr, _xvida, _yvida, _ratio, _total_sweep){
	// Os frames 0..10 cobrem o octante 180..225 graus (45 graus); espelhamos/rotacionamos em multiplos de 90 graus
	var _ang = 360 - (_total_sweep * _ratio)
	var _deg = 0
	var _sy  = 1
	var _rot = 0
	
	if (_ang >= 315) {
		_deg = 360 - _ang
		_sy  = -1
		_rot = 180
	} else if (_ang >= 270) {
		_deg = _ang - 270
		_sy  = 1
		_rot = 90
	} else if (_ang >= 225) {
		_deg = 270 - _ang
		_sy  = -1
		_rot = 90
	} else if (_ang >= 180) {
		_deg = _ang - 180
		_sy  = 1
		_rot = 0
	} else if (_ang >= 135) {
		_deg = 180 - _ang
		_sy  = -1
		_rot = 0
	} else {
		_deg = _ang - 90
		_sy  = 1
		_rot = 270
	}
	
	var _frame = clamp(round((_deg / 45) * 10), 0, 10)
	draw_sprite_ext(_spr, _frame, _xvida, _yvida, 1, _sy, _rot, c_white, 1)
}