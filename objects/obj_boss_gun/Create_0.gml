ship = obj_space_ship;

gun = function()
{
 x = obj_boss1.x;
 y = obj_boss1.y - 35;
	
	
image_angle = point_direction(obj_boss1.x,obj_boss1.y,obj_space_ship.x,obj_space_ship.y);

static timer = 180;
timer--;

	if(timer <= 0)
	 {
		image_yscale = 2.5; 
		var s_spd = 12;
		var _s =instance_create_layer(x,y,"shot",oWreckage);
		_s.image_xscale = 2.9;
		_s.image_yscale = 2.9;
		_s.hspeed = lengthdir_x(s_spd,image_angle);
		_s.vspeed = lengthdir_y(s_spd,image_angle);
		aud_play_sound(sfx_enemy_shot, AUDIO_PRIORITY.ENEMY, false, 0.5);
		timer = 40 ;
	 }

}

