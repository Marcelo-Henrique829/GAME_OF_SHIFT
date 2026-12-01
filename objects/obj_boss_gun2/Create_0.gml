ship = obj_space_ship;

gun = function()
{
 x = obj_boss2.x;
 y = obj_boss2.y - 35;
	
image_angle = point_direction(obj_boss2.x,obj_boss2.y,obj_space_ship.x,obj_space_ship.y);

if(obj_boss1.b_state == BOSS2.B2_DEATH) exit;
static timer = 300;
timer--;

	if(timer <= 0)
	 {
		image_yscale = 2.5; 
		var s_spd = 12;
		var _s =instance_create_layer(x,y,"shot",oWreckage);
		_s.image_xscale = 3;
		_s.image_yscale = 3;
		_s.hspeed = lengthdir_x(s_spd,image_angle);
		_s.vspeed = lengthdir_y(s_spd,image_angle);
		aud_play_sound(sfx_enemy_shot, AUDIO_PRIORITY.ENEMY, false, 0.5);
		timer = 50;
	 }
}