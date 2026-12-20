depth = -y

var _municao_pistol_10 = variable_clone(get_item("Handgun Ammo"))
_municao_pistol_10.ammo = 10

possiveis_drops = [

	_municao_pistol_10,
	{type: "ptas", valor: 500},

]

item_sorteado = possiveis_drops[irandom(array_length(possiveis_drops)-1)]