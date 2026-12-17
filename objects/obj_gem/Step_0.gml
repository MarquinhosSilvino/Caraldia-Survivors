if (global.state != "playing") exit;
if (!instance_exists(obj_player)) exit;

var _dist = point_distance(x, y, obj_player.x, obj_player.y);

if (_dist < obj_player.magnet) {
    var _d = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(5, _d);
    y += lengthdir_y(5, _d);
}

if (_dist < obj_player.radius + radius) {
    obj_player.add_xp(value);
    instance_destroy();
}/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























