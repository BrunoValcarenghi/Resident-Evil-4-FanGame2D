global.pausa = false;
trava = false;

//attributes
//atributos
global.hp = 5;
global.ptas = 0;
global.equiped = 0
can_shoot = true;
shoot_time = 20;
invencible = false;
invencible_time = 60;

//spd
wlk = .8;
run = 1.3;
spd = wlk
hsp = 0
vsp = 0

//directions:
//primeiro digito
// 0 = down
// 1 = down-side
// 2 = side
// 3 = top-side
// 4 = top
//segundo digito
// 0 = image_xscale = 1
// 1 = image_xscale = -1
dir = [0, 0]

//satates
// 0 = idle
// 1 = walk
// 2 = aim
// 3 = knife

controle_status = function(){
	
	//aim idle e walk
	if key_aim state = 2
	else if hsp != 0 or vsp != 0 state = 1
	else state = 0
	
	//facada
	if state = 2 and key_melee state = 3

}

state = 0

sprites = [

	//idle
	[	
		//pistol
		[
			spr_player_pistol_idle_d, 
			spr_player_pistol_idle_sd, 
			spr_player_pistol_idle_s, 
			spr_player_pistol_idle_st, 
			spr_player_pistol_idle_t
		],
		//shotgun
		[
			spr_player_shotgun_idle_d, 
			spr_player_shotgun_idle_sd, 
			spr_player_shotgun_idle_s, 
			spr_player_shotgun_idle_st, 
			spr_player_shotgun_idle_t
		],
	],
	//walk
	[	
		//pistol
		[
			spr_player_pistol_walk_d, 
			spr_player_pistol_walk_sd, 
			spr_player_pistol_walk_s, 
			spr_player_pistol_walk_st, 
			spr_player_pistol_walk_t
		],
		//shotgun
		[
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
		],	
	],
	//aim
	[
		//pistol
		[
			spr_player_pistol_aim_d, 
			spr_player_pistol_aim_sd, 
			spr_player_pistol_aim_s, 
			spr_player_pistol_aim_st, 
			spr_player_pistol_aim_t
		],
		//shotgun
		[
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
		],	
	],
	//knife
	[
		//pistol
		[
			spr_player_pistol_knife_d, 
			spr_player_pistol_knife_sd, 
			spr_player_pistol_knife_s, 
			spr_player_pistol_knife_st, 
			spr_player_pistol_knife_t
		],
		//shotgun
		[
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_sd, 
		],	
	]
	
]
