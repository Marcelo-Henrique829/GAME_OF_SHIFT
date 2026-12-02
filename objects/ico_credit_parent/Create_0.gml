//sprite_index = spr_photocredit_placeholder;

name_txt = "name";

desc_txt = "description";

draw_info = function(v_a = 1,h_a = 1,)
{
	
draw_set_font(fnt_shortcut);
draw_set_valign(v_a);
draw_set_halign(h_a);
draw_set_colour(c_black);
	//nome
	draw_text_transformed(x + sprite_width + 40,y +10,name_txt,1.4,1.4,0);
	//descrição
	//draw_set_alpha(0.8);
		draw_text_transformed_colour(x + sprite_width + 30,y + 30,desc_txt,1.2,1.2,0,c_black,c_black,c_black,c_black,0.8);
	//draw_set_alpha(-1);

draw_set_colour(-1);
draw_set_valign(-1);
draw_set_halign(-1);
draw_set_font(-1);
}