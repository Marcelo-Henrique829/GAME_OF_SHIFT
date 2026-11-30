#region Colisão

/// @function scr_colision(_colliders, _impact_target)
/// @description Move o objeto atual em cada eixo e para ao encontrar colisores.
/// @param _impact_target Alvo opcional que interrompe o movimento e retorna a instância e a normal do contato.
function scr_colision(_colliders = all, _impact_target = noone)
{
    var _remaining_x = abs(hspd);
    var _direction_x = sign(hspd);

    while (_remaining_x > 0)
    {
        var _step_x = min(1, _remaining_x) * _direction_x;
        if (place_meeting(x + _step_x, y, _colliders))
        {
            hspd = 0;
            break;
        }
        if (_impact_target != noone)
        {
            var _hit_x = instance_place(x + _step_x, y, _impact_target);
            if (_hit_x != noone) return { target: _hit_x, normal_x: -_direction_x, normal_y: 0 };
        }

        x += _step_x;
        _remaining_x -= abs(_step_x);
    }

    var _remaining_y = abs(vspd);
    var _direction_y = sign(vspd);

    while (_remaining_y > 0)
    {
        var _step_y = min(1, _remaining_y) * _direction_y;
        if (place_meeting(x, y + _step_y, _colliders))
        {
            vspd = 0;
            break;
        }
        if (_impact_target != noone)
        {
            var _hit_y = instance_place(x, y + _step_y, _impact_target);
            if (_hit_y != noone) return { target: _hit_y, normal_x: 0, normal_y: -_direction_y };
        }

        y += _step_y;
        _remaining_y -= abs(_step_y);
    }

    return undefined;
}

/// Resolve o movimento do jogador de plataforma e aplica o impulso ao tocar a bolha de pulo.
/// @returns {Bool} Indica se a velocidade vertical apontava para baixo antes da colisão final.
function scr_colisao_jogador_plataforma()
{
    var _descending_before_collision = vspd > 0;
    var _bubble_overlap = noone;
    var _impact_target = noone;
    if (state != PlayerStatePlatformer.STOP && state != PlayerStatePlatformer.DEAD
        && !global.player_in_menu && instance_exists(obj_buble_jump))
    {
        _bubble_overlap = instance_place(x, y, obj_buble_jump);
        if (_bubble_overlap == noone) _impact_target = obj_buble_jump;
    }

    var _bubble_hit = noone;
    if (_bubble_overlap != noone && _bubble_overlap != buble_jump_contact)
    {
        _bubble_hit = _bubble_overlap;
    }
    else
    {
        var _impact = scr_colision(collision_targets, _impact_target);
        if (!is_undefined(_impact)) _bubble_hit = _impact.target;
    }

    // Guarda o contato mesmo quando o primeiro impacto veio de fora da máscara.
    buble_jump_contact = (_bubble_hit != noone) ? _bubble_hit : _bubble_overlap;

    if (_bubble_hit != noone)
    {
        _bubble_hit.boing_pendente = true;

        var _dx = ((bbox_left + bbox_right) - (_bubble_hit.bbox_left + _bubble_hit.bbox_right)) * 0.5;
        var _dy = ((bbox_top + bbox_bottom) - (_bubble_hit.bbox_top + _bubble_hit.bbox_bottom)) * 0.5;
        // Usa a distância vertical para inclinar o impulso, sempre apontando para cima.
        var _angulo = clamp(point_direction(0, 0, _dx, -max(1, abs(_dy))), 45, 135);
        var _inclinacao = abs(_angulo - 90) / 45;
        var _forca = max(0, lerp(buble_jump_forca_centro, buble_jump_forca_lateral, _inclinacao));

        hspd = lengthdir_x(_forca, _angulo);
        vspd = lengthdir_y(_forca, _angulo);
        coyote_timer = 0;
        state = PlayerStatePlatformer.JUMP;

        _descending_before_collision = vspd > 0;
        scr_colision(collision_targets);
    }

    return _descending_before_collision;
}

#endregion

#region Caixa arrastável

/// Seleciona a caixa visível mais à frente ou encerra o arraste atual.
function scr_caixa_atualizar_arraste(_pode_arrastar)
{
    if (!_pode_arrastar)
    {
        if (caixa_arrastando)
        {
            // Começa a queda sem herdar o deslocamento do mouse.
            hspd = 0;
            vspd = 0;
        }
        caixa_arrastando = false;
        return;
    }
    if (!mouse_check_button_pressed(mb_left)) return;

    var _selecionada = noone;
    var _profundidade = infinity;
    var _quantidade = instance_number(obj_box);
    for (var _i = 0; _i < _quantidade; _i++)
    {
        var _caixa = instance_find(obj_box, _i);
        if (!_caixa.caixa_ativa || !_caixa.visible || _caixa.image_alpha <= 0
            || _caixa.sprite_index == -1) continue;
        if (_caixa.depth <= _profundidade
            && collision_point(mouse_x, mouse_y, _caixa, true, false) != noone)
        {
            _selecionada = _caixa;
            _profundidade = _caixa.depth;
        }
    }

    caixa_arrastando = (_selecionada == id);
    if (!caixa_arrastando) return;

    // Mantém o ponto clicado sob o mouse ao iniciar o arraste.
    arraste_offset_x = mouse_x - x;
    arraste_offset_y = mouse_y - y;
}

/// Calcula o deslocamento até o ponteiro dentro do círculo de arraste.
function scr_caixa_calcular_velocidade_arraste(_raio)
{
    var _alvo_x = mouse_x - arraste_offset_x;
    var _alvo_y = mouse_y - arraste_offset_y;
    var _distancia = point_distance(arraste_origem_x, arraste_origem_y, _alvo_x, _alvo_y);
    if (_distancia > _raio)
    {
        var _fator = _raio / _distancia;
        _alvo_x = arraste_origem_x + (_alvo_x - arraste_origem_x) * _fator;
        _alvo_y = arraste_origem_y + (_alvo_y - arraste_origem_y) * _fator;
    }

    // O primeiro eixo precisa respeitar o raio com o Y atual da caixa.
    var _dy = y - arraste_origem_y;
    var _alcance_x = sqrt(max(0, _raio * _raio - _dy * _dy));
    hspd = clamp(_alvo_x, arraste_origem_x - _alcance_x, arraste_origem_x + _alcance_x) - x;
    vspd = _alvo_y - y;
}

/// Aplica as colisões da caixa e os limites da sala e do arraste.
function scr_caixa_resolver_movimento(_raio)
{
    // Calcula os limites a partir da máscara, incluindo o tamanho da caixa.
    var _min_x = x - bbox_left;
    var _max_x = x + room_width - 1 - bbox_right;
    var _min_y = y - bbox_top;
    var _max_y = y + room_height - 1 - bbox_bottom;
    x = clamp(x, _min_x, _max_x);
    y = clamp(y, _min_y, _max_y);

    var _hspd_pedido = hspd;
    var _vspd_pedido = vspd;
    hspd = clamp(hspd, _min_x - x, _max_x - x);
    vspd = clamp(vspd, _min_y - y, _max_y - y);
    if (caixa_arrastando)
    {
        // Uma colisão em X pode mudar o alcance permitido em Y.
        var _movimento_y = vspd;
        vspd = 0;
        scr_colision(collision_targets);

        var _dx = x - arraste_origem_x;
        var _alcance_y = sqrt(max(0, _raio * _raio - _dx * _dx));
        vspd = clamp(y + _movimento_y, arraste_origem_y - _alcance_y,
            arraste_origem_y + _alcance_y) - y;
        vspd = clamp(vspd, _min_y - y, _max_y - y);

        var _movimento_x = hspd;
        hspd = 0;
        scr_colision(collision_targets);
        hspd = _movimento_x;
    }
    else
    {
        scr_colision(collision_targets);
    }

    if (hspd != _hspd_pedido) hspd = 0;
    if (vspd != _vspd_pedido) vspd = 0;
}

#endregion

#region Boing

/// Inicializa o boing no evento Create da instância.
function scr_boing_create()
{
    boing_frames = 0;
    boing_escala = 0;
}

/// Atualiza o boing e desenha o sprite atual no evento Draw.
/// @param _disparar Passe true no quadro em que o efeito deve começar.
/// @param _atualizar Passe false nas viewports seguintes do mesmo quadro.
/// @param _desenhar_sprite Passe false para aplicar a deformação retornada a outro desenho.
/// @param _alpha Opacidade do sprite. Por padrão, usa image_alpha.
/// @param _duracao Duração em quadros. Use 0 para desativar o efeito.
/// @param _intensidade Deformação máxima proporcional, entre 0 e 0.99.
/// @param _oscilacoes Número de ciclos de compressão e expansão.
/// @returns {Real} Deformação proporcional do quadro.
function scr_boing_draw(_disparar = false, _atualizar = true, _desenhar_sprite = true,
    _alpha = undefined, _duracao = 24, _intensidade = 0.22, _oscilacoes = 2.5)
{
    if (_atualizar)
    {
        _duracao = max(0, round(_duracao));
        if (_disparar)
        {
            boing_frames = _duracao;
            if (_duracao > 0 && instance_exists(obj_plataformer_control)) aud_play_boing();
        }
        boing_frames = min(boing_frames, _duracao);

        // O seno alterna os eixos enquanto o lerp reduz a amplitude até zero.
        var _progresso = 1 - boing_frames / max(1, _duracao);
        var _amplitude = lerp(clamp(_intensidade, 0, 0.99), 0, _progresso);
        boing_escala = sin(_progresso * 2 * pi * _oscilacoes) * _amplitude;
        boing_frames = max(0, boing_frames - 1);
    }

    if (_desenhar_sprite && visible && sprite_index != -1)
    {
        if (is_undefined(_alpha)) _alpha = image_alpha;
        draw_sprite_ext(sprite_index, image_index, x, y,
            image_xscale * (1 - boing_escala), image_yscale * (1 + boing_escala),
            image_angle, image_blend, _alpha);
    }

    return boing_escala;
}

#endregion

#region Parallax

/// Inicializa o parallax no Create do controlador de plataforma.
function scr_parallax_iniciar()
{
    // 1 acompanha o cenário. Valores menores desaceleram a camada na tela.
    var _configuracoes = [
        { nome: "bg_foreground",      velocidade_x: 1.20, velocidade_y: 1.05 },
        { nome: "bg_near_midground",  velocidade_x: 0.75, velocidade_y: 0.90 },
        { nome: "bg_midground",       velocidade_x: 0.55, velocidade_y: 0.80 },
        { nome: "bg_near_background", velocidade_x: 0.30, velocidade_y: 0.70 },
        { nome: "bg_far_background",  velocidade_x: 0.12, velocidade_y: 0.55 }
    ];

    parallax_camadas = [];
    parallax_camera_inicial = undefined;
    for (var _i = 0; _i < array_length(_configuracoes); ++_i)
    {
        var _configuracao = _configuracoes[_i];
        var _camada = layer_get_id(_configuracao.nome);
        if (_camada == -1 || layer_background_get_id(_camada) == -1) continue;

        array_push(parallax_camadas, {
            id: _camada,
            x_inicial: layer_get_x(_camada),
            y_inicial: layer_get_y(_camada),
            velocidade_x: _configuracao.velocidade_x,
            velocidade_y: _configuracao.velocidade_y
        });
    }
}

/// Posiciona os fundos no End Step, após o Step da câmera.
function scr_parallax_atualizar()
{
    if (array_length(parallax_camadas) == 0 || !view_enabled || !view_visible[0]) return;

    var _camera = view_camera[0];
    if (_camera == -1) return;

    // O centro separa o deslocamento da câmera de uma mudança de zoom.
    var _camera_x = camera_get_view_x(_camera) + camera_get_view_width(_camera) * 0.5;
    var _camera_y = camera_get_view_y(_camera) + camera_get_view_height(_camera) * 0.5;
    if (is_undefined(parallax_camera_inicial))
    {
        parallax_camera_inicial = { x: _camera_x, y: _camera_y };
    }

    var _deslocamento_x = _camera_x - parallax_camera_inicial.x;
    var _deslocamento_y = _camera_y - parallax_camera_inicial.y;
    for (var _i = 0; _i < array_length(parallax_camadas); ++_i)
    {
        var _fundo = parallax_camadas[_i];
        if (!layer_exists(_fundo.id)) continue;

        // A câmera já move o cenário na tela. O offset compensa parte desse movimento.
        layer_x(_fundo.id, _fundo.x_inicial + _deslocamento_x * (1 - _fundo.velocidade_x));
        layer_y(_fundo.id, _fundo.y_inicial + _deslocamento_y * (1 - _fundo.velocidade_y));
    }
}

#endregion

#region Configuração do gerador

/// @function scr_bolhas_iniciar_gerador()
/// @description Define os parâmetros de geração de bolhas no Create do controlador.
function scr_bolhas_iniciar_gerador()
{
    // Capacidade da sala e intervalo de reposição em Steps.
    bolhas_maximo = 60;
    bolhas_intervalo = 15;
    bolhas_tempo_ate_criar = 0; // A primeira bolha pode nascer no primeiro Step.

    // Escala relativa ao sprite, velocidade em pixels por Step e direção em graus.
    bolhas_escala_min = 0.05;
    bolhas_escala_max = 0.30;
    bolhas_velocidade_min = 0.10;
    bolhas_velocidade_max = 0.70;
    bolhas_direcao_min = 0;
    bolhas_direcao_max = 360;
}

#endregion

#region Geração das bolhas

/// @function scr_bolhas_atualizar_gerador()
/// @description Cria no máximo uma bolha por vez no Step do controlador.
function scr_bolhas_atualizar_gerador()
{
    // O limite inclui as bolhas colocadas no editor. Ao liberar uma vaga,
    // o contador zerado permite repô-la já no próximo Step do controlador.
    var _maximo = max(0, floor(bolhas_maximo));
    var _quantidade_atual = instance_number(obj_buble);
    if (_quantidade_atual >= _maximo)
    {
        bolhas_tempo_ate_criar = 0;
        return;
    }

    bolhas_tempo_ate_criar = max(0, bolhas_tempo_ate_criar - 1);
    if (bolhas_tempo_ate_criar > 0)
    {
        return;
    }
    bolhas_tempo_ate_criar = max(1, floor(bolhas_intervalo));

    // Ordena os limites configurados antes de sortear. Escala precisa ser positiva
    // e a menor velocidade permitida é zero.
    var _escala_min = min(bolhas_escala_min, bolhas_escala_max);
    var _escala_max = max(bolhas_escala_min, bolhas_escala_max);
    _escala_min = max(0.01, _escala_min);
    _escala_max = max(_escala_min, _escala_max);

    var _velocidade_min = min(bolhas_velocidade_min, bolhas_velocidade_max);
    var _velocidade_max = max(bolhas_velocidade_min, bolhas_velocidade_max);
    _velocidade_min = max(0, _velocidade_min);
    _velocidade_max = max(_velocidade_min, _velocidade_max);

    var _direcao_min = min(bolhas_direcao_min, bolhas_direcao_max);
    var _direcao_max = max(bolhas_direcao_min, bolhas_direcao_max);
    var _escala = random_range(_escala_min, _escala_max);

    // A bolha nasce em um ponto da sala. Seu Create já a move para a camada de bolhas.
    var _bolha = instance_create_layer(random(room_width), random(room_height), layer, obj_buble);
    _bolha.image_xscale = _escala;
    _bolha.image_yscale = _escala;
    _bolha.speed = random_range(_velocidade_min, _velocidade_max);
    _bolha.direction = random_range(_direcao_min, _direcao_max);
}

#endregion

#region Comportamento de cada bolha

/// @function scr_bolha_iniciar()
/// @description Configura a instância e a ondulação compartilhada pelas bolhas.
function scr_bolha_iniciar()
{
    // Valores das bolhas do editor. O gerador ajusta as propriedades que sorteou.
    speed = 0.3;
    direction = 90;
    image_alpha = 0.55;

    // A primeira bolha cria a camada e seu filtro. As demais reaproveitam os dois.
    var _camada = layer_get_id("layer_bolhas");
    if (_camada == -1)
    {
        _camada = layer_create(-1000, "layer_bolhas");

        var _ondulacao = fx_create("_filter_ripples");
        fx_set_single_layer(_ondulacao, true);
        fx_set_parameter(_ondulacao, "g_RipplesSpeed", 2);
        fx_set_parameter(_ondulacao, "g_RipplesWidth", 64);
        fx_set_parameter(_ondulacao, "g_RipplesAmplitude", 0.5);
        layer_set_fx(_camada, _ondulacao);
    }
    layer = _camada;
}

/// @function scr_bolha_remover_fora_da_sala()
/// @description Remove a bolha no End Step quando todo o sprite estiver fora da sala.
function scr_bolha_remover_fora_da_sala()
{
    // O End Step já recebe a posição atualizada pelo movimento automático.
    if (bbox_right < 0 || bbox_left > room_width
        || bbox_bottom < 0 || bbox_top > room_height)
    {
        instance_destroy();
    }
}

#endregion
