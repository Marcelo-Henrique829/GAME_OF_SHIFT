var _raio = max(0, arraste_raio);
sprite_index = caixa_arrastando ? spr_box_selected_2 : spr_box_3;
var _pode_arrastar = mouse_check_button(mb_left) && caixa_ativa && visible
    && image_alpha > 0 && sprite_index != -1;

// A borda continua sendo atualizada durante o desaparecimento.
var _distancia_origem = point_distance(arraste_origem_x, arraste_origem_y, x, y);
var _no_limite = abs(_distancia_origem - _raio) <= 0.5;
var _borda_alvo = (caixa_arrastando && _pode_arrastar && _no_limite
    && arraste_borda_espessura > 0) ? 0.7 : 0;
var _resposta_borda = clamp(arraste_borda_lerp, 0, 1);
arraste_borda_alpha = clamp(lerp(arraste_borda_alpha, _borda_alvo, _resposta_borda), 0, 0.7);
if (_borda_alvo == 0 && arraste_borda_alpha < 0.001) arraste_borda_alpha = 0;

scr_caixa_atualizar_arraste(_pode_arrastar);
if (caixa_arrastando)
{
    scr_caixa_calcular_velocidade_arraste(_raio);
}
else
{
    hspd = 0;
    vspd += grv;
}
scr_caixa_resolver_movimento(_raio);
