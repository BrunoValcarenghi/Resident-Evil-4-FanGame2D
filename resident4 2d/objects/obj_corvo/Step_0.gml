depth = -y

if place_meeting(x, y, obj_shoot){

	instance_create_layer(x, y, "itens", obj_drop, {item: item_sorteado})
	instance_destroy()

}