depth = -y

if place_meeting(x, y, obj_shoot){

	var _layer_drop = layer_exists("itens") ? "itens" : layer;
	instance_create_layer(x, y, _layer_drop, obj_drop, {item: item_sorteado})
	instance_destroy()

}