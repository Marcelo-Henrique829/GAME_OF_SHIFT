item = "Armario";
is_item = false;
hud_interact = false;

interact_function = function()
{
    if (is_item)
    {
        visible = false;
        add_item(item);
    }
    else if (hud_interact)
    {
        room_change();
    }
}
