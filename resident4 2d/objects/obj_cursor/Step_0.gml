x = mouse_x
y = mouse_y

if instance_exists(obj_player) and 
(obj_player.state = 2 or obj_player.state = 3) image_index	= 1
else image_index = 0

if room = rm_inventory image_alpha = 0
else image_alpha = 1