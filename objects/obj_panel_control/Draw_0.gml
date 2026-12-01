if (room != rm_memory_palace && room != rm_memory_room && room != rm_end) exit;

var _total_paineis = instance_number(obj_panel);
if (_total_paineis == 0) exit;

// O Draw roda por viewport. Só a primeira passagem atualiza os painéis.
painel_atualizar = true;
for (var _vista = 0; view_enabled && _vista < view_current; ++_vista)
{
    if (!view_visible[_vista]) continue;
    painel_atualizar = false;
    break;
}

if (room == rm_end)
{
    var _painel_final = instance_find(obj_panel, 0);
    scr_desenhar_painel_texto(_painel_final, "Obrigado por jogar", fn_UI_1, noone, painel_atualizar,
        c_white, 1, 1.08, 0.15, 24, 0.22, 2.5, 0, 2);
    exit;
}

var _memorias_completas = global.memory_fragment.total >= global.max_memories;
if (room == rm_memory_palace)
{
    if (painel_atualizar) scr_processar_clique_painel_imagem();

    // Resolve a seleção antes de montar a ordem. O painel selecionado é desenhado por último.
    var _ordem = array_create(_total_paineis);
    var _fundo = 0;
    var _frente = _total_paineis - 1;
    for (var _i = 0; _i < _total_paineis; ++_i)
    {
        var _painel = instance_find(obj_panel, _i);
        if (global.selected.is_selected && global.selected.index == _painel.index)
        {
            _ordem[_frente] = _painel;
            --_frente;
        }
        else
        {
            _ordem[_fundo] = _painel;
            ++_fundo;
        }
    }

    for (var _i = 0; _i < _total_paineis; ++_i)
    {
        var _painel = _ordem[_i];
        // O cursor usa o hover calculado pelos scripts neste quadro.
        if (painel_atualizar) _painel.painel_hover = false;
        switch (_painel.index)
        {
            case 0:
                var _memoria = global.memories[MEMORY_ID.memory_1];
                scr_desenhar_painel_imagem(_painel, _memoria.sprite, _memoria.texto, 0.3);
                break;

            case 1:
                var _rotulo_saida = _memorias_completas ? "END" : "Menu";
                var _destino_saida = _memorias_completas ? rm_end : rm_main_menu;
                scr_desenhar_painel_texto(_painel, _rotulo_saida, fn_UI_1, _destino_saida, painel_atualizar,
                    c_white, 1, 1.08, 0.15, 24, 0.22, 2.5, 0, 2);
                break;

            case 2:
                if (global.memory_fragment.total > 0)
                {
                    var _memoria = global.memories[MEMORY_ID.memory_2];
                    scr_desenhar_painel_imagem(_painel, _memoria.sprite, _memoria.texto, 0.3);
                }
                else
                {
                    scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked");
                }
                break;

            case 3:
                scr_desenhar_painel_texto(_painel, "palace of memories", fn_UI_1, noone, painel_atualizar,
                    c_white, 1, 1, 0.15, 24, 0.22, 2.5, 0, 2);
                break;

            case 4:
                if (global.memory_fragment.total > 1)
                {
                    var _id_memoria = _painel.index == 4 ? MEMORY_ID.memory_3 : MEMORY_ID.memory_3;
                    var _memoria = global.memories[_id_memoria];
                    scr_desenhar_painel_imagem(_painel, _memoria.sprite, _memoria.texto, 0.3);
                }
                else
                {
                    scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked");
                }
                break;

            case 5:
                if (global.memory_fragment.total > 2)
                {
                    var _id_memoria = _painel.index == 4 ? MEMORY_ID.memory_3 : MEMORY_ID.memory_4;
                    var _memoria = global.memories[_id_memoria];
                    scr_desenhar_painel_imagem(_painel, _memoria.sprite, _memoria.texto, 0.3);
                }
                else
                {
                    scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked");
                }
                break;
            
            case 6: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 7: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 8: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 9: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 10: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 11: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 12: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;
            case 13: scr_desenhar_painel_bloqueado(_painel, spr_memory_fragment, "memory blocked"); break;

            default:
                if (_painel.visible && _painel.sprite_index != -1)
                {
                    draw_sprite_ext(_painel.sprite_index, _painel.image_index, _painel.x, _painel.y,
                        _painel.image_xscale, _painel.image_yscale, _painel.image_angle,
                        _painel.image_blend, scr_opacidade_painel(_painel));
                }
                break;
        }
    }
}
else
{
    for (var _i = 0; _i < _total_paineis; ++_i)
    {
        var _painel = instance_find(obj_panel, _i);
        if (painel_atualizar) _painel.painel_hover = false;
        // Com a coleção completa, só o painel central recebe desenho e clique.
        if (_memorias_completas && _painel.index != 2) continue;

        switch (_painel.index)
        {
            case 0:
                scr_desenhar_painel_texto(_painel, "MENU", fn_UI_1, rm_main_menu, painel_atualizar,
                    c_white, 1, 1.08, 0.15, 24, 0.22, 2.5, 0, 2);
                break;

            case 1:
                scr_desenhar_painel_texto(_painel, "MEMORIES", fn_UI_1, rm_memory_palace, painel_atualizar,
                    c_white, 1, 1.08, 0.15, 24, 0.22, 2.5, 0, 2);
                break;

            case 2:
                var _rotulo = _memorias_completas ? "MEMORIES" : "NEXT";
                var _destino = _memorias_completas ? rm_memory_palace : global.memory_fragment.proxima_fase;
                scr_desenhar_painel_texto(_painel, _rotulo, fn_UI_1, _destino, painel_atualizar,
                    c_white, 1, 1.08, 0.15, 24, 0.22, 2.5, 0, 2);
                break;

            default:
                if (_painel.visible && _painel.sprite_index != -1)
                {
                    draw_sprite_ext(_painel.sprite_index, _painel.image_index, _painel.x, _painel.y,
                        _painel.image_xscale, _painel.image_yscale, _painel.image_angle,
                        _painel.image_blend, scr_opacidade_painel(_painel));
                }
                break;
        }
    }
}
