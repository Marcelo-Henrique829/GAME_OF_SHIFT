#region Imagens e moldura
// O fragmento já foi contado na chegada. O primeiro libera memory_2.
var _fragmentos_anteriores = max(0, global.memory_fragment.total - 1);
var _id_memoria = min(MEMORY_ID.memory_2 + _fragmentos_anteriores, MEMORY_ID.memory_4);

// Adicione uma entrada por imagem. Os offsets são relativos à posição do objeto.
memoria_imagens = [
    {
        sprite: global.memories[_id_memoria].sprite,
        subimagem: 0,
        offset_x: 0,
        offset_y: 30
    }
];

// A moldura acompanha o tamanho de cada imagem. Use -1 para ocultá-la.
memoria_moldura_sprite = spr_window_1;
#endregion

#region Animação de revelação
// Escala 1 corresponde ao tamanho original. Valores menores no lerp suavizam a entrada.
memoria_escala_inicial = 0.5;
memoria_escala_final = 1.3;
memoria_lerp = 0.08;
#endregion

#region Título
memoria_titulo_fonte = fn_UI;

// A escala é o tamanho máximo. O título encolhe se ultrapassar a margem da GUI.
memoria_titulo = "Memory fragment unlocked";
memoria_titulo_escala = 2;
memoria_titulo_margem = 24;

// As cores usam HSV de 0 a 255. Velocidade 0 mantém a cor inicial.
memoria_titulo_hue_inicial = 0;
memoria_titulo_saturacao = 200;
memoria_titulo_brilho = 255;
memoria_titulo_cor_velocidade = 60;

memoria_sombra_cor = c_black;
memoria_sombra_offset_x = 2;
memoria_sombra_offset_y = 2;
#endregion

#region Estado em execução
memoria_revelando = false;
memoria_alpha = 0;
memoria_escala = max(0, memoria_escala_inicial);

memoria_titulo_hue = memoria_titulo_hue_inicial;
memoria_titulo_cor = make_colour_hsv(memoria_titulo_hue, memoria_titulo_saturacao, memoria_titulo_brilho);
#endregion
