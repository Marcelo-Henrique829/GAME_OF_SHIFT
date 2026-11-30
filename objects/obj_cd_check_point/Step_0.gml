if (visible && image_alpha > 0 && mouse_check_button_pressed(mb_left)
    && collision_point(mouse_x, mouse_y, id, true, false) != noone)
{
    boing_pendente = true;
    checkpoint_texto_tempo = checkpoint_texto_duracao;

    var _controle = instance_find(obj_plataformer_control, 0);
    if (_controle != noone)
    {
        _controle.checkpoint_salvo = { sala: room, x: x, y: y };
    }
}

if (checkpoint_texto_tempo <= 0 && checkpoint_texto_alpha <= 0) exit;

var _fps = max(1, game_get_speed(gamespeed_fps));
checkpoint_texto_tempo = max(0, checkpoint_texto_tempo - 1 / _fps);
var _alpha_alvo = checkpoint_texto_tempo > 0 ? 1 : 0;
var _resposta = 1 - power(0.75, 60 / _fps);
checkpoint_texto_alpha = lerp(checkpoint_texto_alpha, _alpha_alvo, _resposta);
if (abs(checkpoint_texto_alpha - _alpha_alvo) < 0.01)
{
    checkpoint_texto_alpha = _alpha_alvo;
}
