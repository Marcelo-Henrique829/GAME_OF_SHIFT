is_hovered = visible && image_alpha > 0 && sprite_index != -1
    && collision_point(mouse_x, mouse_y, id, true, false) != noone;

if (is_hovered && mouse_check_button_pressed(mb_left))
{
    boing_pendente = true;
}
