draw_sprite(global.maletas[maleta][0], 0, ow, oh)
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
