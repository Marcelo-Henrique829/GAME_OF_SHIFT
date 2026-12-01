y = room_height / 2;
x = room_width + 130;

b_hspd = 0;
b_vspd = 0;
b_vel  = 6;

b2 = obj_boss2;

hp = 400;

ship = obj_space_ship;
s_shot = obj_shot;

enum BOSS
{
	B_IN,	
	B_ACT,
	B_SAME_SIDE,
	B_IN2,
	B_APROACH,
	B_NOONE,
	B_DEATH
}

b_state = BOSS.B_IN;

#region boss behavior

boss_in = function()
{		
   static timer = 520;	
	timer--;
	x = lerp(x,1250,.006);
	
  if(timer <= 0)
   {
	static _sca  = 1;
	static _alp  = 1;
	_sca += 0.1;
	_alp -= 0.05;
	draw_sprite_ext(sprite_index,image_index,x,y,_sca,_sca,0,c_white,_alp);
	
	if(_alp <= 0)
     {	
	  instance_create_layer(x,y - 35,"enemys",obj_boss_gun);	 
	  _sca = 1;
	  _alp = 1;
	  b_state = BOSS.B_ACT;
	  timer = 520;
   	 }
   }	
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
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
		x += 10;		
		if(x >= room_width + 50)
		     {
				y = 590;
				x = -1500;				
				b_state = BOSS.B_SAME_SIDE;
				_timer = 800;
			 }
	 }
	 
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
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
	static vel = 0;
	vel += .1000000000000;
	y += cos(vel)  * 2;
	
	static velx = 0;
	velx += .1000000;	
	x -= sin(velx) * 10;
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
 }	
}

boss_same_side = function()
{	
	static _num = 0;
	x+= 10;	
		if(x >= room_width + 280)
		     {
				_num += 1; 
				y = 590;
				x = -300;				
			 } 
		
		if(_num >= 5)
		 {
			_num = 0; 
			y = room_height / 2;
			x = room_width + 130;
			b_state = BOSS.B_IN2;
		 }
	
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
 }	
}

boss_in2 = function()
{
	static timer = 300;	
	timer--;
	x = lerp(x,1250,.1);
	boss_move(); 
	
	if(timer <= 0)	
	 {
		y = room_height / 2 
	    b_state = choose(BOSS.B_APROACH,BOSS.B_SAME_SIDE,BOSS.B_NOONE);
		timer = 800;
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
 }
	
}

boss_approach = function()
{
	x = lerp(x,room_width / 2,.002);	
	if(x <= (room_width / 2) + 200)
	 {
		b_state = BOSS.B_IN2;
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
 }	 
}

boss_noone = function()
{
	boss_move();
	static _timer = choose(300,400,540);
	_timer--;
	if(_timer <= 0)
	 {
		b_state = choose(BOSS.B_APROACH,BOSS.B_SAME_SIDE,BOSS.B_NOONE);
		_timer = choose(300,400,540);
	 }
if(global.bosshp <= 70)
 {
	 y = room_height / 2;
	 x = 1250;
	b_state = BOSS.B_DEATH;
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

#region draw functions
x2 = 70;

draw_hp = function()
{
	var x1,y1,y2;
	x1 = 70;
	//x2 +=1;
	y1 = 740;
	y2 = y1 +10;
	x2 = lerp(x2,global.bosshp,0.03);	
	var hp_minus = 5
	if(x2 >= global.bosshp - hp_minus)
	 {
		x2 = global.bosshp;
	 }	
	//x2 = clamp(x2,0,hp)
	draw_rectangle(x1,y1,x2,y2,0);
	//debug:
	draw_text(x1,y1 - 20,global.bosshp);
}


#endregion