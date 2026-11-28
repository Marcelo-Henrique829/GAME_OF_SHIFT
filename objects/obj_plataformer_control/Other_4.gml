// As instâncias da sala já existem quando o Room Start roda.
if (instance_exists(obj_player_platform)) exit;

var _inicio = instance_find(obj_start, 0);
if (_inicio == noone) exit;

instance_create_layer(_inicio.x, _inicio.y, layer, obj_player_platform);
