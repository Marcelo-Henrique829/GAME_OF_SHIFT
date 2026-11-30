// Recupera o checkpoint do controlador anterior após o reinício por morte.
var _checkpoint = global.checkpoint_reinicio;
if (!is_undefined(_checkpoint) && _checkpoint.sala == room)
{
    checkpoint_salvo = _checkpoint;
    global.checkpoint_reinicio = undefined;
}

var _jogador = instance_find(obj_player_platform, 0);
if (_jogador != noone)
{
    // A fase pode já ter criado o jogador que foi colocado no editor.
    if (!is_undefined(checkpoint_salvo))
    {
        _jogador.x = checkpoint_salvo.x;
        _jogador.y = checkpoint_salvo.y;
    }
    exit;
}

var _inicio = checkpoint_salvo;
if (is_undefined(_inicio))
{
    _inicio = instance_find(obj_start, 0);
    if (_inicio == noone) exit;
}

instance_create_layer(_inicio.x, _inicio.y, layer, obj_player_platform);
