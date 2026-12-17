if (global.state != "playing") exit;

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

life--;
if (life <= 0) { instance_destroy(); exit; }

var _e = instance_nearest(x, y, obj_enemy);
if (_e != noone && point_distance(x, y, _e.x, _e.y) < _e.radius + radius) {
    _e.hp   -= dmg;
    _e.flash = 4;
    instance_destroy();
}














