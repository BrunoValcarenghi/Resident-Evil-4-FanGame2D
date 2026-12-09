ow = 16
oh = 32

distance = 32
cel = 29

maleta = global.maleta
size = global.maleta_size

item_maleta2 = false
maleta2 = false

cursor = [0,0]
cursor_x = 0
cursor_y = 0

draw_timer = 10

select_item = noone
move = noone
combine = noone
_rotate = false
discard = noone
examine = noone

if global.inventory = noone {
	zerar_inventario()
	inicial_inventario()
}

confere_maleta2()
if item_maleta2 = true maleta2 = true
//show_message(global.inventory)