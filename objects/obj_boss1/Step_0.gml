damage();

if(global.bosshp <= 0)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
 }


switch(b_state)
{
	case BOSS.B_ACT:        boss_act();		     break;
	case BOSS.B_IN:			boss_in();			 break;
	case BOSS.B_SAME_SIDE:  boss_same_side();    break;
	case BOSS.B_IN2:		boss_in2();			 break;
	case BOSS.B_APROACH:	boss_approach();	 break;
	case BOSS.B_NOONE:		boss_noone();		 break;
	case BOSS.B_DEATH:		boss_death();		 break;
}