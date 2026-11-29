#region Espera pela transição de chegada
// O End Step consulta o fade atualizado pelo controlador neste quadro.
if (!memoria_revelando)
{
    var _controle = instance_find(obj_control, 0);
    if (_controle != noone && (_controle.fade_current_room != room
        || _controle.fade_out_active || _controle.fade_in_active))
    {
        exit;
    }
    memoria_revelando = true;
}
#endregion

#region Animação da imagem e do título
// Mantém a suavização equivalente a 60 FPS, mesmo em outra taxa de quadros.
var _fps = max(1, game_get_speed(gamespeed_fps));
var _velocidade_memoria = clamp(memoria_lerp, 0, 1);
var _resposta = 1 - power(1 - _velocidade_memoria, 60 / _fps);
memoria_alpha = clamp(lerp(memoria_alpha, 1, _resposta), 0, 1);

var _escala_final = max(0, memoria_escala_final);
memoria_escala = lerp(memoria_escala, _escala_final, _resposta);
if (1 - memoria_alpha < 0.001) memoria_alpha = 1;
if (abs(_escala_final - memoria_escala) < 0.001) memoria_escala = _escala_final;

// Avança o tom em unidades por segundo e volta ao início ao completar o ciclo.
var _passo_cor = max(0, memoria_titulo_cor_velocidade) / _fps;
memoria_titulo_hue = (memoria_titulo_hue + _passo_cor) mod 256;
memoria_titulo_cor = make_colour_hsv(memoria_titulo_hue, memoria_titulo_saturacao, memoria_titulo_brilho);
#endregion
