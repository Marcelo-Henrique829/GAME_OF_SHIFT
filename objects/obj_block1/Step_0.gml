var _plus =  0.04;
image_alpha+=_plus;
image_alpha = clamp(image_alpha,0,1);

if(image_angle == 180 or image_angle == 0)
 {
  image_blend = c_green;			 
  global.gba_block01 = 1;
 }
else
 {
  image_blend = c_red;		 
  global.gba_block01 = 0;
 }

if(position_meeting(mouse_x,mouse_y,self))
{
	if(mouse_check_button_pressed(mb_left))
	 {
		image_angle+=90;
		aud_play_sound(sfx_gba_click, AUDIO_PRIORITY.UI);
	 }
}
if(image_angle >= 360)
{
 image_angle = 0;	  
}

