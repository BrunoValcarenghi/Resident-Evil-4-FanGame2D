function create_itens(){

o = [

	"Move",
	"Equip",
	"Use",
	"Combine",
	"Examine",
	"Discard",

]

var _wepons = [

	{	
		
		type: "weapon",
		nome: "Handgun",
		desc: "A standard 9mm handgun.",
		size: [3, 2],
		spr: spr_handgun,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 10,
		capacity: 10,
		
	},
	
	{	
		
		type: "weapon",
		nome: "Shotgun",
		desc: "A 12-gauge pump-action shotgun. Don't leave home without it.",
		size: [8, 2],
		spr: spr_shotgun,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 6,
		capacity: 6,
		
	},
	
	{	
		
		type: "weapon",
		nome: "Blacktail",
		desc: "A 9mm handgun with superior handling.",
		size: [3, 2],
		spr: spr_blacktail,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 35,
		capacity: 35,
		
	},
	
	{	
		
		type: "weapon",
		nome: "Striker",
		desc: " Equipped with the advantages of wide-shot, it enables faster \nfiring than the standard shotgun.",
		size: [5, 2],
		spr: spr_striker,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 100,
		capacity: 100,
		
	},
	
	{	
		
		type: "weapon",
		nome: "Rifle (semi-auto)",
		desc: "A .223 caliber rifle capable of firing faster than the standard rifle.",
		size: [7, 2],
		spr: spr_semiauto,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 24,
		capacity: 24,
		
	},
	
	{	
		
		type: "weapon",
		nome: "TMP",
		desc: "A fully-automatic machine pistol. Fires custom 9mm's.",
		size: [3, 2],
		spr: spr_tmp,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 250,
		capacity: 250,
		
	},
	
	{	
		
		type: "weapon",
		nome: "Broken Butterfly",
		desc: "A very powerful .45 magnum revolver. This will make anyone's day.",
		size: [4, 2],
		spr: spr_magnum,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
		ammo: 12,
		capacity: 12,
		
	},
	
]

var _ammo = [

	{	
		type: "ammo",
		nome: "Handgun Ammo",
		desc: "A box of 9mm rounds.",
		size: [2, 1],
		spr: spr_ammo_pistol,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		ammo: 50,
		capacity: 50,
		
	},
	
	{	
		type: "ammo",
		nome: "Shotgun Shells",
		desc: "12-gauge shells. Use them with any shotgun.",
		size: [2, 1],
		spr: spr_ammo_shotgun,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		ammo: 15,
		capacity: 15,
		
	},
	
	{	
		type: "ammo",
		nome: "TMP Ammo",
		desc: "Custom 9mm ammunition.",
		size: [2, 1],
		spr: spr_ammo_tmp,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		ammo: 100,
		capacity: 100,
		
	},
	
	{	
		type: "ammo",
		nome: "Rifle Ammo",
		desc: "Ammo to be used with any .223 caliber rifle.",
		size: [2, 1],
		spr: spr_ammo_rifle,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		ammo: 10,
		capacity: 10,
		
	},
	
	{	
		type: "ammo",
		nome: "Magnum Ammo",
		desc: "Ammo to be used with any .45 caliber Magnum.",
		size: [2, 1],
		spr: spr_ammo_magnum,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		ammo: 10,
		capacity: 10,
		
	},

]

var _granades = [

	{	
		
		type: "granades",
		nome: "Flash Grenade",
		desc: "Use it to blind offenders momentarily.",
		size: [1, 2],
		spr: spr_granade_flash,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
	},
	
	{	
		
		type: "granades",
		nome: "Hand Grenade",
		desc: " A handy explosive that will detonate several seconds after \nthrowing it.",
		size: [1, 2],
		spr: spr_granade_hand,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
	},
	
	{	
		
		type: "granades",
		nome: "Incendiary Grenade",
		desc: "A powerful explosive that blasts attackers with flames.",
		size: [1, 2],
		spr: spr_granade_incendiary,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		
	},

]

var _heal = [

	{	
		type: "heal",
		nome: "First Aid Spray",
		desc: "Completely restores health.",
		size: [1, 2],
		spr: spr_spray,
		orientation: 0,
		margin: 0,
		options: [o[0], o[2], o[4], o[5]],
		
		heal: 2400
		
	},
	
	{	
		type: "heal",
		nome: "Green herb",
		desc: "Herb that restores partial health.",
		size: [1, 2],
		spr: spr_herb1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[2], o[3], o[4], o[5]],
		
		herb: spr_mistura1,
		
		heal: 600
		
	},
	
	{	
		type: "heal",
		nome: "Yellow herb",
		desc: "Mixing it with a Green Herb will increase your maximum health.",
		size: [1, 2],
		spr: spr_herb2,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		herb: spr_mistura2,
		
		heal: 0
		
	},
	
	{	
		type: "heal",
		nome: "Red herb",
		desc: "Mixing it with a Green Herb will completely restore health.",
		size: [1, 2],
		spr: spr_herb3,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		
		herb: spr_mistura3,
		
		heal: 0
		
	},
	
	{	
		type: "heal",
		nome: "Mixed herbs",
		desc: "A mixture of herbs. Restores health significantly.",
		size: [1, 2],
		spr: spr_mistura_frasco,
		orientation: 0,
		margin: 0,
		options: [o[0], o[4], o[5]],
		
		herb: [],
		
		heal: 0,
		
	},

]

global.itens = array_concat( _wepons, _granades, _ammo, _heal)

}

create_itens()