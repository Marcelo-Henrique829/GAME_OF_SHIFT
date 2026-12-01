screenshake();

if (!instance_exists(ship)) exit;
if (ship.hp <= 0)
{
    rm_restart();
    exit;
}

switch(sps_rm_state)
{
	case RM_SPS.ENEMY : enemy_mode() ;break;
	case RM_SPS.STOP  :  stop_mode() ;break;
	case RM_SPS.BOSS  :  boss_mode() ;break;
}
