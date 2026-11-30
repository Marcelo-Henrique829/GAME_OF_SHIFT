var _atualizar = true;
for (var _vista = 0; view_enabled && _vista < view_current; ++_vista)
{
    if (!view_visible[_vista]) continue;
    _atualizar = false;
    break;
}

scr_boing_draw(boing_pendente, _atualizar);
if (_atualizar) boing_pendente = false;

if (checkpoint_texto_alpha <= 0 || image_alpha <= 0) exit;

var _fonte_anterior = draw_get_font();
var _halign_anterior = draw_get_halign();
var _valign_anterior = draw_get_valign();
draw_set_font(fn_UI_3);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);

var _texto = "Checkpoint";
var _texto_x = (bbox_left + bbox_right) * 0.5;
var _texto_y = bbox_top - 8;
var _escala = lerp(0.85, 1, checkpoint_texto_alpha);
var _alpha = checkpoint_texto_alpha * image_alpha;
var _contorno = 2;
for (var _angulo = 0; _angulo < 360; _angulo += 45)
{
    draw_text_transformed_color(_texto_x + lengthdir_x(_contorno, _angulo),
        _texto_y + lengthdir_y(_contorno, _angulo), _texto, _escala, _escala, 0,
        c_black, c_black, c_black, c_black, _alpha);
}
draw_text_transformed_color(_texto_x, _texto_y, _texto, _escala, _escala, 0,
    c_white, c_white, c_white, c_white, _alpha);

draw_set_font(_fonte_anterior);
draw_set_halign(_halign_anterior);
draw_set_valign(_valign_anterior);
