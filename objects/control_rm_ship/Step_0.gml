screenshake();
rm_restart();

if(keyboard_check_pressed(vk_space))
 {
	global.spaceships_points = 10.5;
 }


switch(sps_rm_state)
{
	case RM_SPS.ENEMY : enemy_mode() ;break;
	case RM_SPS.STOP  :  stop_mode() ;break;
}


if(ship.state = SHIP_STATE.DEFEAT) exit

