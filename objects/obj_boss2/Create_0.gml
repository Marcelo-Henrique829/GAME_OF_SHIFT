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
	B2_ACT,
	B2_SAME_SIDE,
	B2_IN2,
	B2_APROACH,
	B2_NOONE,
	B2_DEATH
}

b_state = BOSS2.B2_IN;

#region boss behavior

boss_in = function()
{		
   static timer = 520;	
	timer--;
	x = lerp(x,116,.006);
	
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
	  _sca = 1;
	  _alp = 1;
	  b_state = BOSS2.B2_ACT;
	  timer = 520;
   	 }
   }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }   
}

boss_act = function()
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
				x =  room_width + 1800;			
				b_state = BOSS2.B2_SAME_SIDE;
				_timer = 800;
			 }
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }	 
}

boss_same_side = function()
{
	static _num = 0;
	x-= 10;
	
		if(x <= 0 - 280)
		     {
				_num +=1; 
				y = 178;
				x = room_width + 300;				
			 } 
		
		if(_num >= 5)
		 {
			_num = 0; 
			y = room_height / 2;
			x = -40;
			b_state = BOSS2.B2_IN2;
		 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }	
}

boss_in2 = function()
{
	static timer = 300;	
	timer--;
	x = lerp(x,116,.1);
	boss_move();

	if(timer <= 0)	
	 { 
	    b_state = choose(BOSS2.B2_APROACH,BOSS2.B2_SAME_SIDE,BOSS2.B2_NOONE);  
		timer = 800;
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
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
	
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }
}

boss_approach = function()
{
	x = lerp(x,room_width / 2,.002);	
	if(x >= (room_width / 2) - 200)
	 {
		b_state = BOSS2.B2_IN2;
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }
}

boss_noone = function()
{
	boss_move();
	static _timer = choose(300,400,540);
	_timer--;
	if(_timer <= 0)
	 {
		b_state = choose(BOSS2.B2_APROACH,BOSS2.B2_SAME_SIDE,BOSS2.B2_NOONE);
		_timer = choose(300,400,540);
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 116;
	b_state = BOSS2.B2_DEATH;
 }	 
}

boss_death = function()
{
	y += 5;	
	if(y >= room_height + 120)
	 {
		instance_destroy();
	 }
}

#endregion
