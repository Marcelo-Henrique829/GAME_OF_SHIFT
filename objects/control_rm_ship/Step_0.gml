screenshake();
show_debug_overlay(1.2);

if(keyboard_check_pressed(ord("R")))
 {
	room_restart();
 }

if(keyboard_check_pressed(vk_enter))
 {
	instance_create_layer(-50,-50,"enemys",obj_boss1);
	instance_create_layer(-50,-50,"enemys",obj_boss2);
 }


if(ship.state = SHIP_STATE.DEFEAT) exit

/*
create_enemy_shooter();
create_base_enemy();
create_explode_enemy();*/