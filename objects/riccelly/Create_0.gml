// Inherit the parent event
event_inherited();

name_txt = "Riccelly";
desc_txt = "Programmer";

draw_info = function()
{
	
draw_set_font(fnt_shortcut);
draw_set_valign(-1);
draw_set_halign(-1);
draw_set_colour(c_black);
	//nome
	draw_text_transformed(x + sprite_width + 20,y +10,name_txt,1.4,1.4,0);
	//descrição
	//draw_set_alpha(0.8);
		draw_text_transformed_colour(x + sprite_width + 20,y + 30,desc_txt,1.2,1.2,0,
		c_black,c_black,c_black,c_black,0.6);
	//draw_set_alpha(-1);

draw_set_colour(-1);
draw_set_valign(-1);
draw_set_halign(-1);
draw_set_font(-1);
}