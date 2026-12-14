function move_col(){

#region //movement

// correr / andar (em estado critico <= 400 HP: danger_walk = metade de wlk, danger_run = wlk)
var _em_perigo = (global.hp <= 400)
if (_em_perigo) {
	spd = key_sprint ? wlk : (wlk * 0.7)
} else {
	spd = key_sprint ? run : (wlk * 1.2)
}

hsp = (key_right - key_left) * spd
vsp = (key_down - key_up) * spd


#endregion

#region //collision

if (place_meeting(x+hsp, y, obj_col)){
	
	while (!place_meeting(x+sign(hsp), y, obj_col)){
	x = x + sign(hsp)
	}
	
	hsp = 0

}

x += hsp

if (place_meeting(x, y+vsp, obj_col)){
	
	while (!place_meeting(x, y+sign(vsp), obj_col)){
	y = y + sign(vsp)
	}
	
	vsp = 0

}

y += vsp
#endregion

}