function get_input(){

// movement keys
// teclas de movimiento
// teclas de movimentação
key_up = keyboard_check(ord("W"))
key_left = keyboard_check(ord("A"))
key_down =  keyboard_check(ord("S"))
key_right = keyboard_check(ord("D"))

key_aim = mouse_check_button(mb_right)
key_shoot = mouse_check_button(mb_left)
key_knife_aim = keyboard_check(vk_space)

key_sprint = keyboard_check(vk_control)

key_inventory = keyboard_check_pressed(vk_escape)

key_interactive = keyboard_check_pressed(ord("E"))
key_reload = keyboard_check_pressed(ord("R"))

}