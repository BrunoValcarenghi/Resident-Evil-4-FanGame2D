draw_sprite(global.maletas[maleta][0], 0, ow - (fade_transition*10), oh)
draw_sprite(spr_interface, 0, 0, 0)

draw_set_font(f_menu)

draw_interface()

if maleta2 draw_maleta_secundaria()
draw_grid()

draw_select_item()

move_item()
combine_item()
draw_discard()
draw_examine()

draw_set_colour(#49343d)
if fade_transition > .1 fade_transition/=1.05
draw_set_alpha(fade_transition)
draw_rectangle(0, 0, room_width, room_height, 0)
draw_set_alpha(1)