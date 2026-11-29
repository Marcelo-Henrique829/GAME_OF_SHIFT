y = room_height / 2;
x = -40;

b_hspd = 0;
b_vspd = 0;
b_vel  = 6;

hp = 400;

ship   = obj_space_ship;
s_shot = obj_shot;

enum BOSS2
{
	B2_IN,	
	B2_NOONE,
	B2_SAME_SIDE
}

b_state = BOSS2.B2_IN;

#region boss behavior

boss_in = function()
{		
   static timer = 300;	
	timer--;
	x = lerp(x,116,.1);
	
  if(timer <= 0)
   {
	static _sca  = 1;
	static _alp  = 1;
	_sca += 0.1;
	_alp -= 0.05;
	draw_sprite_ext(sprite_index,image_index,x,y,_sca,_sca,0,c_white,_alp);
	
	if(_alp <= 0)
     {	
	  instance_create_layer(x,y - 35,"enemys",obj_boss_gun2);	 
	  timer = 120;
	  _sca = 1;
	  _alp = 1;
	  b_state = BOSS2.B2_NOONE; return 1;
   	 }
   }	  
}

boss_noone = function()
{
	static _timer = 800;
	_timer--;
	boss_move();
	//x -= _move;
	if(_timer <= 0 )
	 {
		x -= 10;
		
		if(x <= -20)
		     {
				y = 178;
				x =  room_width + 500;			
				b_state = BOSS2.B2_SAME_SIDE;
			 }
	 }
}

boss_same_side = function()
{
	
	x-= 5;
	
		if(x <= 0 - 280)
		     {
				y = 178;
				x = room_width + 300;				
			 } 
}


damage = function()
{	
	if(place_meeting(x,y,s_shot)) //levando tiro
		{			
			screen_shake(2.3,2.3); 
			hitstop(2,70);
			global.bosshp -=0.0999;
			hp-=0.0999;

		}		
}

boss_move = function()
{
	static vely = 0;
	vely += .1000000000000;
	y -= cos(vely);
	
	static velx = 0;
	velx += .1000000;	
	x += sin(velx) * 10;
	
	//y+=b_vspd;
}

#endregion
