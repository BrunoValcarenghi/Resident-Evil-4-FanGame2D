ow = 16
oh = 32

distance = 32
cel = 29

maleta = 0
size = global.maletas[maleta][1]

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

equiped = noone

if global.inventory = noone {
	zerar_inventario()
	inicial_inventario()
}
//show_message(global.inventory)