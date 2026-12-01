damage();



switch(b_state)
{
	case BOSS2.B2_ACT:		    boss_act();      break;
	case BOSS2.B2_IN:			boss_in();	     break;
	case BOSS2.B2_SAME_SIDE:	boss_same_side();break;
	case BOSS2.B2_IN2:			boss_in2();      break;
	case BOSS2.B2_APROACH:		boss_approach(); break;
	case BOSS2.B2_NOONE:		boss_noone();	 break;
	case BOSS2.B2_DEATH:		boss_death();	 break;
}