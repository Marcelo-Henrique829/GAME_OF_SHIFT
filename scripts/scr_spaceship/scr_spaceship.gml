#macro SPACESHIP_BOSS_HP 400

global.black_screen = 0;
global.surface = noone;
global.histop = 0;
global.bosshp = SPACESHIP_BOSS_HP;
global.spaceships_points = 0;

// O dano pode ocorrer em quadros consecutivos. Deixa o som atual terminar.
function spaceship_play_enemy_damage()
{
    if (!audio_is_playing(sfx_enemy_damage))
    {
        aud_play_sound(sfx_enemy_damage, AUDIO_PRIORITY.ENEMY);
    }
}

function dust_effect(_x,_y)
{
  if(surface_exists(global.surface))
   {
	surface_set_target(global.surface);   
	repeat(random_range(5,15))
	 {
		instance_create_layer(_x,_y,"shot",obj_dust);
	 }
	surface_reset_target();
   }
}

function hitstop(_time = 2, _spd = 20 )
{
 var _hit =	instance_create_layer(x,y,layer,obj_hitstop);
 
 _hit.time_stop = _time;
 _hit.spd_stop	= _spd ;
		
}
