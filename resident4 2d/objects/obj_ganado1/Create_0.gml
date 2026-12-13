// Herda toda a base de IA, combate, stagger, queda e drops do obj_enemy
event_inherited();

// --- ATRIBUTOS DO GANADO 1 (machado corpo a corpo - valores RE4 2005) ---
max_hp        = 750; // ~5 tiros de Handgun base (150 cada) ou 2 tiros de Shotgun de perto
hp            = max_hp;
damage_amount = 300; // Machadada = 300 HP (1.25 barras; 4 golpes matam Leon com 5 barras)

spd_walk  = 0.5;
spd_chase = 1.15;

detect_range  = 130;
lose_range    = 260;
patrol_radius = 80;
use_spot_anim = true;

attack_range           = 24;
attack_hit_range       = 32;
attack_hit_frame_start = 8;
attack_hit_frame_end   = 11;
attack_cooldown_max    = 45;

can_ranged = false; // Ganado 1 ataca apenas corpo a corpo

stagger_threshold = 2;    // 2 tiros de pistola -> cambaleia (stagger)
stagger_duration  = 150;
down_duration     = 45;

// --- SPRITES [d, sd, st] ---
spr = {
	idle:      [spr_ganado_idle_d,      spr_ganado_idle_sd,      spr_ganado_idle_st],
	walk:      [spr_ganado_walk_d,      spr_ganado_walk_sd,      spr_ganado_walk_st],
	spot:      [spr_ganado_apontar_d,   spr_ganado_apontar_sd,   spr_ganado_apontar_st],
	chase:     [spr_ganado_chase_d,     spr_ganado_chase_sd,     spr_ganado_chase_st],
	attack:    [spr_ganado_attack_d,    spr_ganado_attack_sd,    spr_ganado_attack_st],
	ranged:    [noone,                  noone,                   noone],
	idle_hit:  [spr_ganado_idle_hit_d,  spr_ganado_idle_hit_sd,  spr_ganado_idle_hit_st],
	chase_hit: [spr_ganado_chase_hit_d, spr_ganado_chase_hit_sd, spr_ganado_chase_hit_st],
	stagger:   [spr_ganado_stagger_d,   spr_ganado_stagger_sd,   spr_ganado_stagger_st],
	fall:      [spr_ganado_fall_d,      spr_ganado_fall_sd,      spr_ganado_fall_st],
	get_up:    [spr_ganado_get_up_d,    spr_ganado_get_up_sd,    spr_ganado_get_up_st]
};

sprite_index = spr.idle[facing];

// --- DROPS DO GANADO 1 ---
drop_chance = 0.7;

var _ammo_pistol = variable_clone(get_item("Handgun Ammo"));
_ammo_pistol.ammo = 10;

var _ammo_shotgun = variable_clone(get_item("Shotgun Shells"));
_ammo_shotgun.ammo = 5;

possiveis_drops = [
	_ammo_pistol,
	_ammo_shotgun,
	{ type: "ptas", valor: 300 },
	{ type: "ptas", valor: 500 }
];
