function create_itens(){

o = [
	"Move",    // 0
	"Equip",   // 1
	"Use",     // 2
	"Combine", // 3
	"Examine", // 4
	"Discard", // 5
]

var _wepons = [

	// [0] Handgun (Silver Ghost)
	{
		type: "weapon",
		category: "handgun",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Handgun",
		has_laser: true,
		aim_sway: 2.2,
		desc: "A standard 9mm handgun.",
		size: [3, 2],
		spr: spr_handgun,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handgun Ammo",
		ammo: 10,
		capacity: 10,
		infinite_ammo: false,

		buy_price: 8000,
		sell_price: 4000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 1.0, price: 0 },
					{ value: 1.2, price: 7000 },
					{ value: 1.4, price: 10000 },
					{ value: 1.6, price: 15000 },
					{ value: 1.8, price: 18000 },
					{ value: 2.0, price: 20000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.47, price: 0 },
					{ value: 0.40, price: 5000 },
					{ value: 0.33, price: 12000 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 1.73, price: 0 },
					{ value: 1.47, price: 4000 },
					{ value: 0.87, price: 10000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 10, price: 0 },
					{ value: 13, price: 4000 },
					{ value: 16, price: 6000 },
					{ value: 19, price: 8000 },
					{ value: 22, price: 10000 },
					{ value: 25, price: 12000 }
				]
			}
		],
		exclusive: {
			desc: "Increases critical headshot chance by 5x.",
			price: 57000,
			crit_mult: 5
		}
	},

	// [1] Shotgun (W-870)
	{
		type: "weapon",
		category: "shotgun",
		sfx_shoot: sfx_shotgun_shoot,
		sfx_reload: sfx_shotgun_reload,
		nome: "Shotgun",
		has_laser: true,
		aim_sway: 2.0,
		desc: "A 12-gauge pump-action shotgun. Don't leave home without it.",
		size: [8, 2],
		spr: spr_shotgun,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Shotgun Shells",
		ammo: 6,
		capacity: 6,
		infinite_ammo: false,

		buy_price: 20000,
		sell_price: 10000,

		// Perfil RE4 2005 (Shotgun inicial: dispersao media, 8.0 -> 6.0 = 75% de longe, 38% critico na cabeca)
		shotgun_spread: 18,
		shotgun_pellets: 6,
		shotgun_close_range: 95,
		shotgun_far_ratio: 0.75,
		head_crit_chance: 0.38,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 4.0, price: 0 },
					{ value: 4.5, price: 15000 },
					{ value: 5.0, price: 20000 },
					{ value: 6.0, price: 30000 },
					{ value: 7.0, price: 40000 },
					{ value: 8.0, price: 50000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.53, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.03, price: 0 },
					{ value: 2.43, price: 7000 },
					{ value: 1.50, price: 15000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 6,  price: 0 },
					{ value: 8,  price: 6000 },
					{ value: 10, price: 8000 },
					{ value: 12, price: 12000 },
					{ value: 15, price: 18000 },
					{ value: 18, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Deals full close-range damage even at long distance.",
			price: 90000,
			no_dropoff: true
		}
	},

	// [2] Blacktail
	{
		type: "weapon",
		category: "handgun",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Blacktail",
		has_laser: true,
		aim_sway: 1.6,
		desc: "A 9mm handgun with superior handling.",
		size: [3, 2],
		spr: spr_blacktail,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handgun Ammo",
		ammo: 15,
		capacity: 15,
		infinite_ammo: false,

		buy_price: 24000,
		sell_price: 12000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 1.6, price: 0 },
					{ value: 1.8, price: 15000 },
					{ value: 2.0, price: 18000 },
					{ value: 2.3, price: 24000 },
					{ value: 2.7, price: 30000 },
					{ value: 3.2, price: 40000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.47, price: 0 },
					{ value: 0.40, price: 10000 },
					{ value: 0.27, price: 20000 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 1.70, price: 0 },
					{ value: 1.47, price: 8000 },
					{ value: 0.83, price: 15000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 15, price: 0 },
					{ value: 18, price: 8000 },
					{ value: 21, price: 10000 },
					{ value: 25, price: 15000 },
					{ value: 30, price: 20000 },
					{ value: 35, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 4.5.",
			price: 80000,
			firepower: 4.5
		}
	},

	// [3] Striker
	{
		type: "weapon",
		category: "shotgun",
		sfx_shoot: sfx_shotgun_shoot,
		sfx_reload: sfx_shotgun_reload,
		nome: "Striker",
		has_laser: true,
		aim_sway: 2.2,
		desc: "Equipped with the advantages of wide-shot, it enables faster \nfiring than the standard shotgun.",
		size: [5, 2],
		spr: spr_striker,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Shotgun Shells",
		ammo: 12,
		capacity: 12,
		infinite_ammo: false,

		buy_price: 43000,
		sell_price: 21500,

		// Perfil RE4 2005 (Striker: dispersao muito aberta Wide-Shot, cano curto, 12.0 -> 4.0 = 33.3% de longe, 38% critico na cabeca)
		shotgun_spread: 32,
		shotgun_pellets: 8,
		shotgun_close_range: 70,
		shotgun_far_ratio: 0.333,
		head_crit_chance: 0.38,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 6.0,  price: 0 },
					{ value: 7.0,  price: 25000 },
					{ value: 8.0,  price: 28000 },
					{ value: 9.0,  price: 32000 },
					{ value: 10.0, price: 40000 },
					{ value: 12.0, price: 60000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.10, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.00, price: 0 },
					{ value: 2.40, price: 8000 },
					{ value: 1.50, price: 15000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 12, price: 0 },
					{ value: 14, price: 10000 },
					{ value: 16, price: 12000 },
					{ value: 20, price: 16000 },
					{ value: 24, price: 18000 },
					{ value: 28, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Capacity to 100 rounds.",
			price: 60000,
			capacity: 100
		}
	},

	// [4] Rifle (semi-auto)
	{
		type: "weapon",
		category: "rifle",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Rifle (semi-auto)",
		has_laser: false,
		aim_sway: 1.4,
		desc: "A .223 caliber rifle capable of firing faster than the standard rifle.",
		size: [7, 2],
		spr: spr_semiauto,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Rifle Ammo",
		ammo: 10,
		capacity: 10,
		infinite_ammo: false,

		buy_price: 35000,
		sell_price: 17500,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 7.0,  price: 0 },
					{ value: 8.0,  price: 15000 },
					{ value: 9.0,  price: 18000 },
					{ value: 11.0, price: 24000 },
					{ value: 13.0, price: 30000 },
					{ value: 15.0, price: 40000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.43, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 2.33, price: 0 },
					{ value: 1.90, price: 9000 },
					{ value: 1.33, price: 18000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 10, price: 0 },
					{ value: 12, price: 10000 },
					{ value: 14, price: 12000 },
					{ value: 17, price: 15000 },
					{ value: 20, price: 20000 },
					{ value: 24, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firing Speed to 0.80.",
			price: 80000,
			firing_speed: 0.80
		}
	},

	// [5] TMP
	{
		type: "weapon",
		category: "smg",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "TMP",
		has_laser: true,
		aim_sway: 2.8,
		desc: "A fully-automatic machine pistol. Fires custom 9mm's.",
		size: [3, 2],
		spr: spr_tmp,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "TMP Ammo",
		ammo: 30,
		capacity: 30,
		infinite_ammo: false,

		buy_price: 10000,
		sell_price: 5000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 0.4, price: 0 },
					{ value: 0.5, price: 7000 },
					{ value: 0.6, price: 14000 },
					{ value: 0.8, price: 18000 },
					{ value: 1.0, price: 24000 },
					{ value: 1.2, price: 35000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.10, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 2.37, price: 0 },
					{ value: 1.93, price: 5000 },
					{ value: 1.17, price: 15000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 30,  price: 0 },
					{ value: 50,  price: 7000 },
					{ value: 100, price: 15000 },
					{ value: 150, price: 20000 },
					{ value: 200, price: 25000 },
					{ value: 250, price: 35000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 1.8.",
			price: 100000,
			firepower: 1.8
		}
	},

	// [6] Broken Butterfly
	{
		type: "weapon",
		category: "magnum",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Broken Butterfly",
		has_laser: true,
		aim_sway: 2.6,
		desc: "A very powerful .45 magnum revolver. This will make anyone's day.",
		size: [4, 2],
		spr: spr_magnum,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Magnum Ammo",
		ammo: 6,
		capacity: 6,
		infinite_ammo: false,

		buy_price: 38000,
		sell_price: 19000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 13.0, price: 0 },
					{ value: 15.0, price: 25000 },
					{ value: 17.0, price: 30000 },
					{ value: 20.0, price: 35000 },
					{ value: 24.0, price: 50000 },
					{ value: 28.0, price: 70000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.70, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.67, price: 0 },
					{ value: 2.93, price: 15000 },
					{ value: 2.33, price: 20000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 6,  price: 0 },
					{ value: 8,  price: 15000 },
					{ value: 10, price: 20000 },
					{ value: 12, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 50.0.",
			price: 150000,
			firepower: 50.0
		}
	},

	// [7] Red9 (placeholder spr_egg1)
	{
		type: "weapon",
		category: "handgun",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Red9",
		has_laser: true,
		aim_sway: 3.2,
		desc: "A 9mm handgun with impressive firepower. Can be fitted with a Stock.",
		size: [4, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handgun Ammo",
		ammo: 8,
		capacity: 8,
		infinite_ammo: false,

		buy_price: 14000,
		sell_price: 7000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 1.6, price: 0 },
					{ value: 1.9, price: 15000 },
					{ value: 2.2, price: 20000 },
					{ value: 2.5, price: 24000 },
					{ value: 3.0, price: 28000 },
					{ value: 3.7, price: 45000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.53, price: 0 },
					{ value: 0.47, price: 10000 },
					{ value: 0.40, price: 15000 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 2.37, price: 0 },
					{ value: 2.20, price: 6000 },
					{ value: 1.67, price: 10000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 8,  price: 0 },
					{ value: 10, price: 6000 },
					{ value: 12, price: 8000 },
					{ value: 15, price: 12000 },
					{ value: 18, price: 16000 },
					{ value: 22, price: 22000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 6.5.",
			price: 80000,
			firepower: 6.5
		}
	},

	// [8] Punisher (placeholder spr_egg1)
	{
		type: "weapon",
		category: "handgun",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Punisher",
		has_laser: true,
		aim_sway: 2.2,
		desc: "A 9mm handgun with piercing rounds capable of penetrating two targets.",
		size: [3, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handgun Ammo",
		ammo: 10,
		capacity: 10,
		infinite_ammo: false,
		pierce_count: 2,

		buy_price: 20000,
		sell_price: 10000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 0.9, price: 0 },
					{ value: 1.1, price: 10000 },
					{ value: 1.3, price: 15000 },
					{ value: 1.5, price: 20000 },
					{ value: 1.7, price: 25000 },
					{ value: 1.9, price: 35000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.47, price: 0 },
					{ value: 0.40, price: 10000 },
					{ value: 0.33, price: 20000 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 1.70, price: 0 },
					{ value: 1.47, price: 8000 },
					{ value: 0.83, price: 18000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 10, price: 0 },
					{ value: 13, price: 8000 },
					{ value: 16, price: 10000 },
					{ value: 20, price: 15000 },
					{ value: 24, price: 18000 },
					{ value: 28, price: 24000 }
				]
			}
		],
		exclusive: {
			desc: "Bullets penetrate up to 5 targets.",
			price: 40000,
			pierce_count: 5
		}
	},

	// [9] Matilda (placeholder spr_egg1)
	{
		type: "weapon",
		category: "handgun",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Matilda",
		has_laser: true,
		aim_sway: 2.4,
		desc: "A 9mm handgun capable of firing 3-round bursts.",
		size: [5, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handgun Ammo",
		ammo: 15,
		capacity: 15,
		infinite_ammo: false,
		burst_count: 3,

		buy_price: 70000,
		sell_price: 35000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 1.5, price: 0 },
					{ value: 1.7, price: 15000 },
					{ value: 1.9, price: 17000 },
					{ value: 2.1, price: 20000 },
					{ value: 2.3, price: 25000 },
					{ value: 2.5, price: 35000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.47, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 1.73, price: 0 },
					{ value: 1.47, price: 6000 },
					{ value: 0.87, price: 15000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 15, price: 0 },
					{ value: 18, price: 7000 },
					{ value: 21, price: 10000 },
					{ value: 24, price: 12000 },
					{ value: 27, price: 16000 },
					{ value: 30, price: 20000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Capacity to 100 rounds.",
			price: 35000,
			capacity: 100
		}
	},

	// [10] Riot Gun (placeholder spr_egg1)
	{
		type: "weapon",
		category: "shotgun",
		sfx_shoot: sfx_shotgun_shoot,
		sfx_reload: sfx_shotgun_reload,
		nome: "Riot Gun",
		has_laser: true,
		aim_sway: 1.7,
		desc: "A 12-gauge shotgun with improved handling and tighter spread.",
		size: [8, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Shotgun Shells",
		ammo: 7,
		capacity: 7,
		infinite_ammo: false,

		buy_price: 32000,
		sell_price: 16000,

		// Perfil RE4 2005 (Riot Gun: dispersao fechada/concentrada, 10.0 -> 8.0 = 80% de longe, 38% critico na cabeca)
		shotgun_spread: 10,
		shotgun_pellets: 6,
		shotgun_close_range: 110,
		shotgun_far_ratio: 0.80,
		head_crit_chance: 0.38,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 5.0, price: 0 },
					{ value: 5.5, price: 20000 },
					{ value: 6.0, price: 24000 },
					{ value: 6.5, price: 28000 },
					{ value: 7.0, price: 32000 },
					{ value: 8.0, price: 50000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.53, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.03, price: 0 },
					{ value: 2.43, price: 7000 },
					{ value: 1.50, price: 20000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 7,  price: 0 },
					{ value: 9,  price: 10000 },
					{ value: 11, price: 12000 },
					{ value: 13, price: 15000 },
					{ value: 15, price: 20000 },
					{ value: 17, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 10.0.",
			price: 120000,
			firepower: 10.0
		}
	},

	// [11] Rifle (Bolt-Action) - ja tem spr_rifle!
	{
		type: "weapon",
		category: "rifle",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Rifle",
		has_laser: false,
		aim_sway: 1.4,
		desc: "A bolt-action .223 caliber rifle with devastating long-range power.",
		size: [9, 1],
		spr: spr_rifle,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Rifle Ammo",
		ammo: 5,
		capacity: 5,
		infinite_ammo: false,

		buy_price: 12000,
		sell_price: 6000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 4.0,  price: 0 },
					{ value: 5.0,  price: 10000 },
					{ value: 6.0,  price: 12000 },
					{ value: 8.0,  price: 20000 },
					{ value: 10.0, price: 25000 },
					{ value: 12.0, price: 35000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 2.73, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 4.00, price: 0 },
					{ value: 3.23, price: 8000 },
					{ value: 2.33, price: 18000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 5,  price: 0 },
					{ value: 7,  price: 6000 },
					{ value: 9,  price: 8000 },
					{ value: 12, price: 12000 },
					{ value: 15, price: 18000 },
					{ value: 18, price: 25000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 30.0.",
			price: 80000,
			firepower: 30.0
		}
	},

	// [12] Killer7 (placeholder spr_egg1)
	{
		type: "weapon",
		category: "magnum",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Killer7",
		has_laser: true,
		aim_sway: 1.8,
		desc: "A semi-automatic .45 magnum with high base power and fast reload.",
		size: [4, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Magnum Ammo",
		ammo: 7,
		capacity: 7,
		infinite_ammo: false,

		buy_price: 77700,
		sell_price: 38850,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 25.0, price: 0 },
					{ value: 30.0, price: 62000 },
					{ value: 35.0, price: 78000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.70, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 1.83, price: 0 },
					{ value: 1.53, price: 20000 },
					{ value: 0.93, price: 30000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 7,  price: 0 },
					{ value: 10, price: 30000 },
					{ value: 14, price: 40000 }
				]
			}
		],
		exclusive: noone
	},

	// [13] Mine Thrower (placeholder spr_egg1)
	{
		type: "weapon",
		category: "special",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Mine Thrower",
		has_laser: true,
		aim_sway: 2.2,
		desc: "Fires explosive darts that detonate shortly after impact.",
		size: [5, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Mine Darts",
		ammo: 5,
		capacity: 5,
		infinite_ammo: false,

		buy_price: 9800,
		sell_price: 4900,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 2.0, price: 0 },
					{ value: 4.0, price: 25000 },
					{ value: 6.0, price: 45000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.33, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.43, price: 0 },
					{ value: 2.57, price: 18000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 5,  price: 0 },
					{ value: 7,  price: 25000 },
					{ value: 10, price: 40000 }
				]
			}
		],
		exclusive: {
			desc: "Darts home in on targets and have an expanded blast radius.",
			price: 30000,
			homing: true
		}
	},

	// [14] Rocket Launcher (placeholder spr_egg1)
	{
		type: "weapon",
		category: "special",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Rocket Launcher",
		has_laser: false,
		aim_sway: 1.8,
		desc: "A single-use rocket launcher capable of obliterating almost any foe.",
		size: [8, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: noone,
		ammo: 1,
		capacity: 1,
		infinite_ammo: false,
		single_use: true,

		buy_price: 30000,
		sell_price: 15000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 99.9, price: 0 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.0, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 0, price: 0 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 1, price: 0 }
				]
			}
		],
		exclusive: noone
	},

	// [15] Chicago Typewriter (placeholder spr_egg1 - arma desbloqueavel)
	{
		type: "weapon",
		category: "smg",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Chicago Typewriter",
		has_laser: true,
		aim_sway: 1.5,
		desc: "A classic .45 submachine gun with infinite ammunition.",
		size: [7, 3],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: noone,
		ammo: 999,
		capacity: 999,
		infinite_ammo: true,

		buy_price: 1000000,
		sell_price: 500000,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 10.0, price: 0 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 0.10, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 0, price: 0 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 999, price: 0 }
				]
			}
		],
		exclusive: noone
	},

	// [16] Handcannon (placeholder spr_egg1 - arma desbloqueavel)
	{
		type: "weapon",
		category: "magnum",
		sfx_shoot: sfx_handgun_shoot,
		sfx_reload: sfx_handgun_reload,
		nome: "Handcannon",
		has_laser: true,
		aim_sway: 3.0,
		desc: "A .50 caliber magnum of absurd destructive power.",
		size: [4, 2],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],

		ammo_type: "Handcannon Ammo",
		ammo: 3,
		capacity: 3,
		infinite_ammo: false,

		buy_price: 0,
		sell_price: 0,

		exclusive_active: false,

		// 0 = Firepower | 1 = Firing Speed | 2 = Reload Speed | 3 = Capacity
		upgrades: [
			{
				nome: "Firepower",
				lvl: 0,
				niveis: [
					{ value: 30.0, price: 0 },
					{ value: 35.0, price: 40000 },
					{ value: 40.0, price: 50000 },
					{ value: 45.0, price: 70000 },
					{ value: 50.0, price: 90000 },
					{ value: 60.0, price: 120000 }
				]
			},
			{
				nome: "Firing Speed",
				lvl: 0,
				niveis: [
					{ value: 1.17, price: 0 }
				]
			},
			{
				nome: "Reload Speed",
				lvl: 0,
				niveis: [
					{ value: 3.67, price: 0 },
					{ value: 2.87, price: 25000 },
					{ value: 1.83, price: 50000 }
				]
			},
			{
				nome: "Capacity",
				lvl: 0,
				niveis: [
					{ value: 3,  price: 0 },
					{ value: 4,  price: 15000 },
					{ value: 5,  price: 20000 },
					{ value: 6,  price: 25000 },
					{ value: 8,  price: 35000 },
					{ value: 10, price: 50000 }
				]
			}
		],
		exclusive: {
			desc: "Increases Firepower to 99.9 and grants infinite ammunition.",
			price: 200000,
			firepower: 99.9,
			infinite_ammo: true
		}
	},

]

// ============================================================================
// GRANADAS (RE4 Classico 2005 - nao vendidas pelo Mercador, apenas vendaveis)
// ============================================================================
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
		buy_price: 0,
		sell_price: 500
	},

	{
		type: "granades",
		nome: "Hand Grenade",
		desc: "A handy explosive that will detonate several seconds after \nthrowing it.",
		size: [1, 2],
		spr: spr_granade_hand,
		orientation: 0,
		margin: 0,
		options: [o[0], o[1], o[4], o[5]],
		buy_price: 0,
		sell_price: 2000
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
		buy_price: 0,
		sell_price: 1000
	},

]

// ============================================================================
// MUNICOES (RE4 Classico 2005 - nao vendaveis soltas ao Mercador)
// ============================================================================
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
		buy_price: 0,
		sell_price: 0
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
		buy_price: 0,
		sell_price: 0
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
		buy_price: 0,
		sell_price: 0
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
		buy_price: 0,
		sell_price: 0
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
		buy_price: 0,
		sell_price: 0
	},

	{
		type: "ammo",
		nome: "Mine Darts",
		desc: "Explosive darts for the Mine Thrower.",
		size: [2, 1],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		ammo: 5,
		capacity: 5,
		buy_price: 0,
		sell_price: 0
	},

	{
		type: "ammo",
		nome: "Handcannon Ammo",
		desc: "Massive .50 caliber rounds for the Handcannon.",
		size: [2, 1],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[3], o[4], o[5]],
		ammo: 10,
		capacity: 10,
		buy_price: 0,
		sell_price: 0
	},

]

// ============================================================================
// ITENS DE CURA & OVOS (RE4 Classico 2005)
// ============================================================================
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
		heal: 2400,
		buy_price: 5000,
		sell_price: 2500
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
		heal: 600,
		buy_price: 0,
		sell_price: 500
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
		heal: 0,
		buy_price: 0,
		sell_price: 3000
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
		heal: 0,
		buy_price: 0,
		sell_price: 2000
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
		buy_price: 0,
		sell_price: 0
	},

	{
		type: "heal",
		nome: "Chicken Egg",
		desc: "A white chicken egg. Restores a small amount of health.",
		size: [1, 1],
		spr: spr_egg1,
		orientation: 0,
		margin: 0,
		options: [o[0], o[2], o[4], o[5]],
		heal: 400,
		buy_price: 0,
		sell_price: 300
	},

	{
		type: "heal",
		nome: "Brown Chicken Egg",
		desc: "A brown chicken egg. Restores a fair amount of health.",
		size: [1, 1],
		spr: spr_egg2,
		orientation: 0,
		margin: 0,
		options: [o[0], o[2], o[4], o[5]],
		heal: 800,
		buy_price: 0,
		sell_price: 600
	},

	{
		type: "heal",
		nome: "Gold Chicken Egg",
		desc: "A rare golden egg. Completely restores health.",
		size: [1, 1],
		spr: spr_egg3,
		orientation: 0,
		margin: 0,
		options: [o[0], o[2], o[4], o[5]],
		heal: 2400,
		buy_price: 0,
		sell_price: 3000
	},

]

global.itens = array_concat(_wepons, _granades, _ammo, _heal)

}

// Busca qualquer item em global.itens pelo nome (evita quebrar indices ao adicionar novos itens!)
function get_item(_nome){
	for (var i = 0; i < array_length(global.itens); i++) {
		if (global.itens[i].nome == _nome) return global.itens[i];
	}
	return noone;
}

// Retorna o atributo atual de uma arma considerando o nivel de upgrade e Exclusive
// _stat pode ser indice (0=Firepower, 1=Firing Speed, 2=Reload Speed, 3=Capacity) ou texto ("firepower", etc.)
function get_weapon_stat(_weapon, _stat){
	if (!is_struct(_weapon) || !variable_struct_exists(_weapon, "upgrades")) return 0;

	var _keys = ["firepower", "firing_speed", "reload_speed", "capacity"];
	var _idx = is_real(_stat) ? _stat : array_get_index(_keys, _stat);
	if (_idx < 0 || _idx >= array_length(_weapon.upgrades)) return 0;

	var _key = _keys[_idx];

	// Se o Exclusive estiver ativo e sobrescrever esse atributo, usa o valor do Exclusive
	if (variable_struct_exists(_weapon, "exclusive_active")
	&& _weapon.exclusive_active
	&& is_struct(_weapon.exclusive)
	&& variable_struct_exists(_weapon.exclusive, _key)) {
		return _weapon.exclusive[$ _key];
	}

	var _up = _weapon.upgrades[_idx];
	var _lvl = clamp(_up.lvl, 0, array_length(_up.niveis) - 1);
	return _up.niveis[_lvl].value;
}

// Preco de venda exato das misturas de ervas no RE4 (2005)
function calcular_preco_ervas(_herbs){
	var _verdes = array_count(_herbs, spr_mistura1);
	var _amar   = array_contains(_herbs, spr_mistura2);
	var _verm   = array_contains(_herbs, spr_mistura3);

	if (_verdes >= 1 && _verm && _amar) return 10000; // G+R+Y
	if (_verdes >= 1 && _verm)          return 5000;  // G+R
	if (_verdes >= 1 && _amar)          return 3500;  // G+Y
	if (_verdes >= 3)                   return 2500;  // G+G+G
	if (_verdes == 2)                   return 1200;  // G+G
	if (_verdes == 1)                   return 500;   // G
	if (_amar && _verm)                 return 5000;  // R+Y
	if (_amar)                          return 3000;  // Y
	if (_verm)                          return 2000;  // R
	return 0;
}

create_itens()
