if(position_meeting(x,y,enemy_ar))
 {
				dust_effect(x,y);  
		 	    instance_destroy();
 }
	
if(position_meeting(x,y,enemy_ar[3]))
 {	
	global.spaceships_points+= 1;
 }	