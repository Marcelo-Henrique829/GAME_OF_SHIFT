#region Trilha da plataforma
// O obj_control lê esta faixa e coordena os fades com a troca de sala.
if (is_undefined(global.trilha_plataforma_nivel_1))
{
    global.trilha_plataforma_nivel_1 = choose(snd_frutiger_wii_music, snd_frutiger_aero_music);
}

room_music_sound = global.trilha_plataforma_nivel_1;
if (room == rm_platform_level_2)
{
    global.plataformer_level_atual = 2;
    room_music_sound = (room_music_sound == snd_frutiger_wii_music)
        ? snd_frutiger_aero_music : snd_frutiger_wii_music;
}
#endregion

#region Bolhas
scr_bolhas_iniciar_gerador();
#endregion

#region Parallax
scr_parallax_iniciar();
#endregion

checkpoint_salvo = undefined;
