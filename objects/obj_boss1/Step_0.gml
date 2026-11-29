damage();

switch(b_state)
{
	case BOSS.B_NOONE: boss_noone();		 break;
	case BOSS.B_IN:	   boss_in();			 break;
	case BOSS.B_SAME_SIDE: boss_same_side(); break;
}