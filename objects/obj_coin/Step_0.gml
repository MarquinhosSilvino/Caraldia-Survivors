if (global.state != "playing") exit;
if (!instance_exists(obj_player)) exit;

var _dist = point_distance(x, y, obj_player.x, obj_player.y);

if (_dist < obj_player.magnet) {
    var _d = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(6, _d);
    y += lengthdir_y(6, _d);
}

if (_dist < obj_player.radius + radius) {
    global.run_coins += value;
    instance_destroy();
}





















