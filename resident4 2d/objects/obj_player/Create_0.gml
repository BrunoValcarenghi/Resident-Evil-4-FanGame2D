global.pausa = false;
trava = false;

//attributes
//atributos
if (!variable_global_exists("hp_limit")) global.hp_limit = 10;
if (!variable_global_exists("hp_max"))   global.hp_max = 5;
if (!variable_global_exists("hp"))       global.hp = global.hp_max;
if (!variable_global_exists("ptas"))         global.ptas = 0;
if (!variable_global_exists("equiped"))      global.equiped = 0;
if (!variable_global_exists("equiped_slot")) global.equiped_slot = [0, 0];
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

//states
// 0 = idle
// 1 = walk
// 2 = aim
// 3 = knife
// 4 = run
// 5 = reload
// 6 = kick
// 7 = hit
// 8 = death
// 9 = danger_idle
// 10 = danger_walk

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

	// 0 - idle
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
	// 1 - walk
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
			spr_player_shotgun_walk_d, 
			spr_player_shotgun_walk_sd, 
			spr_player_shotgun_walk_s, 
			spr_player_shotgun_walk_st, 
			spr_player_shotgun_walk_t
		],	
	],
	// 2 - aim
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
			spr_player_shotgun_aim_d, 
			spr_player_shotgun_aim_sd, 
			spr_player_shotgun_aim_s, 
			spr_player_shotgun_aim_st, 
			spr_player_shotgun_aim_t
		],	
	],
	// 3 - knife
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
			spr_player_shotgun_knife_d, 
			spr_player_shotgun_knife_sd, 
			spr_player_shotgun_knife_s, 
			spr_player_shotgun_knife_st, 
			spr_player_shotgun_knife_t
		],	
	],
	// 4 - run
	[
		//pistol
		[
			spr_player_pistol_run_d, 
			spr_player_pistol_run_sd, 
			spr_player_pistol_run_s, 
			spr_player_pistol_run_st, 
			spr_player_pistol_run_t
		],
		//shotgun
		[
			spr_player_shotgun_run_d, 
			spr_player_shotgun_run_sd, 
			spr_player_shotgun_run_s, 
			spr_player_shotgun_run_st, 
			spr_player_shotgun_run_t
		],
	],
	// 5 - reload
	[
		//pistol
		[
			spr_player_pistol_reload_d, 
			spr_player_pistol_reload_sd, 
			spr_player_pistol_reload_s, 
			spr_player_pistol_reload_st, 
			spr_player_pistol_reload_t
		],
		//shotgun
		[
			spr_player_shotgun_reload_d, 
			spr_player_shotgun_reload_sd, 
			spr_player_shotgun_reload_s, 
			spr_player_shotgun_reload_st, 
			spr_player_shotgun_reload_t
		],
	],
	// 6 - kick
	[
		//pistol
		[
			spr_player_pistol_kick_d, 
			spr_player_pistol_kick_sd, 
			spr_player_pistol_kick_s, 
			spr_player_pistol_kick_st, 
			spr_player_pistol_kick_t
		],
		//shotgun
		[
			spr_player_shotgun_kick_d, 
			spr_player_shotgun_kick_sd, 
			spr_player_shotgun_kick_s, 
			spr_player_shotgun_kick_st, 
			spr_player_shotgun_kick_t
		],
	],
	// 7 - hit
	[
		//pistol
		[
			spr_player_pistol_hit_d, 
			spr_player_pistol_hit_sd, 
			spr_player_pistol_hit_s, 
			spr_player_pistol_hit_st, 
			spr_player_pistol_hit_t
		],
		//shotgun
		[
			spr_player_shotgun_hit_d, 
			spr_player_shotgun_hit_sd, 
			spr_player_shotgun_hit_s, 
			spr_player_shotgun_hit_st, 
			spr_player_shotgun_hit_t
		],
	],
	// 8 - death
	[
		//pistol
		[
			spr_player_pistol_death_d, 
			spr_player_pistol_death_sd, 
			spr_player_pistol_death_s, 
			spr_player_pistol_death_st, 
			spr_player_pistol_death_t
		],
		//shotgun
		[
			spr_player_shotgun_death_d, 
			spr_player_shotgun_death_sd, 
			spr_player_shotgun_death_s, 
			spr_player_shotgun_death_st, 
			spr_player_shotgun_death_t
		],
	],
	// 9 - danger_idle
	[
		//pistol
		[
			spr_player_pistol_danger_idle_d, 
			spr_player_pistol_danger_idle_sd, 
			spr_player_pistol_danger_idle_s, 
			spr_player_pistol_danger_idle_st, 
			spr_player_pistol_danger_idle_t
		],
		//shotgun
		[
			spr_player_shotgun_danger_idle_d, 
			spr_player_shotgun_danger_idle_sd, 
			spr_player_shotgun_danger_idle_s, 
			spr_player_shotgun_danger_idle_st, 
			spr_player_shotgun_danger_idle_t
		],
	],
	// 10 - danger_walk
	[
		//pistol
		[
			spr_player_pistol_danger_walk_d, 
			spr_player_pistol_danger_walk_sd, 
			spr_player_pistol_danger_walk_s, 
			spr_player_pistol_danger_walk_st, 
			spr_player_pistol_danger_walk_t
		],
		//shotgun
		[
			spr_player_shotgun_danger_walk_d, 
			spr_player_shotgun_danger_walk_sd, 
			spr_player_shotgun_danger_walk_s, 
			spr_player_shotgun_danger_walk_st, 
			spr_player_shotgun_danger_walk_t
		],
	],
	
]
