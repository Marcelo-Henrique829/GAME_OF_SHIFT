#region Trilha da nave
// O obj_control toca esta faixa e sincroniza os fades com a troca de sala.
room_music_sound = snd_space_ship_music;
#endregion

randomise();
enemys = [oEnemy_sps,oEnemy_explode,oEnemy03,oEnemy04,oEnemyp_follow];
gba = obj_gba;
gba_blocks = [obj_block1,obj_block2,obj_block3];
ship = obj_space_ship;


enum RM_SPS 
{
	ENEMY,
	STOP,
	BOSS,

}

sps_rm_state = RM_SPS.ENEMY;
boss_fragmento = noone;

#region surface
global.surface = surface_create(room_width,room_height);

create_surface = function()
{
	if(!surface_exists(global.surface))
	 {
		global.surface = surface_create(room_width,room_height);		
		if (surface_exists(global.surface) && surface_set_target(global.surface))
		 {
			draw_clear_alpha(c_black,0);
			surface_reset_target();
		 }
	 }
	else
	 {
		draw_surface(global.surface,0,0);
	 }
}

#endregion


create_base_enemy = function()
{
 static timer_create = 240;
	
	timer_create--;
	if(timer_create <= 0)
	 {
		var random_posx = choose(-65,1430);
		var random_num = choose(1,2,3);		
		 repeat(random_num)
		  {
			var random_posy = choose(-350,-200,163,398,935,1250);  
			var _enemy = instance_create_layer(random_posx,random_posy,"enemys",enemys[0]);
		  }
		// Um som de propulsão por grupo de inimigos que entra na fase.
		aud_play_sound(sfx_inimigo_propulsao, AUDIO_PRIORITY.ENEMY, false, 0.35);
		timer_create = choose(120,240,300);
	 }
}

create_explode_enemy = function()
{
	static timer_create = 900;
	timer_create--;
	if(timer_create <= 0)
	 {
		var _qtd_bomb = choose(1,2,3);		
		var random_posx = choose(-40,room_width + 40);			
	repeat(_qtd_bomb)
		{			
		var random_posy = choose(180,282,400,540,630);		
			var _bomb = instance_create_layer(random_posx,random_posy,"enemys",enemys[1]);
		}
		static _t_min = 10;
		static _t_max = 20;
		timer_create = irandom_range(game_get_speed(gamespeed_fps)*_t_min,
		game_get_speed(gamespeed_fps)*_t_max);	
	 }			
}

create_enemy_shooter = function()
{
	static _timer = 800;
	_timer--;
	var _posy = choose(-151,994);
	var _posx = room_width / 2;
	if(_timer <= 0)
	 {
		var _enemy = instance_create_layer(_posx,_posy,"enemys",enemys[2]);
		static _t_min = 15;
		static _t_max = 25;
		_timer =irandom_range(game_get_speed(gamespeed_fps)*_t_min,
		game_get_speed(gamespeed_fps)*_t_max);
	 }
}

create_middle_enemy = function()
{
	static _timer = game_get_speed(gamespeed_fps) * 36;
	_timer--;
	if(_timer <= 0)
	 {
		instance_create_layer(-20,0,"enemys",enemys[3]);
		_timer = choose(3200,4600,5800,6400);
	 }
}

create_enemy_follow = function()
{
	static _timer = choose(game_get_speed(gamespeed_fps) * 80,game_get_speed(gamespeed_fps) * 100);
	_timer--;
	if(_timer <= 0)
	 {
		instance_create_layer(0,0,"enemys",enemys[4]);
		_timer = game_get_speed(gamespeed_fps) * irandom_range(40,70);
	 }
}

screenshake = function()
{
   view_xport = global.screen_shakex;
   view_yport = global.screen_shakey; 
   
   global.screen_shakex = lerp(global.screen_shakex,0,.1);
   global.screen_shakey = lerp(global.screen_shakey,0,.1);
}

black_screen = function()
{
		if(global.black_screen == 0) exit;
		var _c = c_black;
		static _time = game_get_speed(gamespeed_fps) * 10;
		var _t = get_timer() / 190500;
		var _alpha = cos(_t) * 3;
		_time--;
	
		draw_sprite_ext(spr_black_screen,0,0,0,21,20,1,c_black,_alpha);
		 if(_time <= 0)
		  {  
			_time = game_get_speed(gamespeed_fps) * 10;  
			global.black_screen = 0;		
		  }

}

enemy_mode = function()
{
	
create_enemy_shooter();
create_base_enemy();
create_explode_enemy();
create_middle_enemy();
create_enemy_follow();

if(global.spaceships_points >= 55.5)
 {
		sps_rm_state = RM_SPS.STOP;	
 }
}

stop_mode = function()
{
	static _timer =	500;
	_timer--;	
	if(_timer <= 0)
	 {
	  global.bosshp = SPACESHIP_BOSS_HP;
	  instance_create_layer(0 - 150,0 - 150,"enemys",obj_boss1);
	  instance_create_layer(0 - 150,0 - 150,"enemys",obj_boss2);		 
	  sps_rm_state = RM_SPS.BOSS;
	  _timer = 500;
	 }

}

boss_mode = function()
{
    // Os dois chefes usam o mesmo HP e somem ao terminar a animação de derrota.
    if (boss_fragmento != noone || global.bosshp > 0
        || instance_exists(obj_boss1) || instance_exists(obj_boss2)) return;

    boss_fragmento = instance_create_layer(room_width * 0.5, room_height * 0.5, layer,
        obj_memory_fragment, { image_xscale: 0.33, image_yscale: 0.33 });
}

// undefined indica que ainda não existe uma derrota aguardando o fade.
derrota_reinicio_sala = undefined;

rm_restart = function()
{
    if (ship.hp > 0 || !is_undefined(derrota_reinicio_sala)) return;

    var _controle = instance_find(obj_control, 0);
    if (_controle == noone) _controle = instance_create_depth(0, 0, -10000, obj_control);
    if (_controle.fade_in_active || _controle.player_dead_active) return;

    derrota_reinicio_sala = global.spaceships_points <= 10.5;
    _controle.fade_target_room = room;
    _controle.fade_restart_room = true;
    _controle.fade_in_progress = 0;
    _controle.fade_out_active = false;
    _controle.fade_in_active = true;
    global.fade_active = true;
};

// O fade chama esta rotina com a tela coberta. true reinicia a sala inteira.
concluir_derrota = function()
{
    var _reiniciar_sala = derrota_reinicio_sala;
    derrota_reinicio_sala = undefined;
    if (_reiniciar_sala)
    {
        global.spaceships_points = 0;
        return true;
    }

    ship.x = -41;
    ship.y = -820.5;
    ship.hp = 5;
    ship.image_angle = 0;
    ship.sprite_index = spr_spaceShip;
    ship.image_index = 0;
    ship.state = SHIP_STATE.ENTER;

    if (instance_exists(obj_boss1)) instance_destroy(obj_boss1);
    if (instance_exists(obj_boss2)) instance_destroy(obj_boss2);
    if (instance_exists(boss_fragmento)) instance_destroy(boss_fragmento);
    boss_fragmento = noone;
    sps_rm_state = RM_SPS.STOP;
    return false;
};
