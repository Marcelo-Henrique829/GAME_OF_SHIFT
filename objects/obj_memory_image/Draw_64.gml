// O título aparece junto da memória, depois da transição de sala.
if (!memoria_revelando || memoria_alpha <= 0 || image_alpha <= 0) exit;
if (variable_global_exists("fade_active") && global.fade_active) exit;

var _fonte_anterior = draw_get_font();
var _halign_anterior = draw_get_halign();
var _valign_anterior = draw_get_valign();
var _cor_anterior = draw_get_colour();
var _alpha_anterior = draw_get_alpha();
draw_set_font(memoria_titulo_fonte);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(clamp(memoria_alpha * image_alpha, 0, 1));

// Ajusta a escala do título à largura disponível.
var _largura_gui = display_get_gui_width();
var _margem_titulo = max(0, memoria_titulo_margem);
var _largura_titulo = max(1, _largura_gui - _margem_titulo * 2);
var _escala_para_caber = _largura_titulo / max(1, string_width(memoria_titulo));
var _escala_titulo = min(memoria_titulo_escala, _escala_para_caber);
var _titulo_x = _largura_gui * 0.5;
var _titulo_y = _margem_titulo + string_height("Mg") * _escala_titulo * 0.5;

draw_set_colour(memoria_sombra_cor);
draw_text_transformed(_titulo_x + memoria_sombra_offset_x, _titulo_y + memoria_sombra_offset_y,
    memoria_titulo, _escala_titulo, _escala_titulo, 0);
draw_set_colour(memoria_titulo_cor);
draw_text_transformed(_titulo_x, _titulo_y, memoria_titulo, _escala_titulo, _escala_titulo, 0);

draw_set_font(_fonte_anterior);
draw_set_halign(_halign_anterior);
draw_set_valign(_valign_anterior);
draw_set_colour(_cor_anterior);
draw_set_alpha(_alpha_anterior);
