depth = -y + 12
alpha_timer = 1
alpha = 1

var _item_color = #7a6d79

if item = -1 exit

if is_real(item){

	var _temp = variable_clone(global.itens[item])
	
	if _temp.type = "ammo" and qnt != 0{
	
		_temp.ammo = qnt
	
	}
	
	item = _temp

}

switch item.type{

	case "heal":
		_item_color = #99966d
		break;
		
	case "granades":
		_item_color = #b76051
		break;
		
	case "ammo":
		_item_color = #b76051
		break;

}

image_blend = _item_color