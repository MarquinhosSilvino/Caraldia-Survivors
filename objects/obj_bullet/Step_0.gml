if (global.state != "playing") exit;

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);
image_angle = dir;

life--;
if (life <= 0) {
    if (kind == "orb") explodir(); else instance_destroy();
    exit;
}

if (kind == "orb") {
    var _e = instance_nearest(x, y, obj_enemy);
    if (_e != noone && point_distance(x, y, _e.x, _e.y) < _e.radius + radius) explodir();
} else {
    var _self = id;
    with (obj_enemy) {
        if (point_distance(x, y, _self.x, _self.y) < radius + _self.radius && !_self.ja_acertou(id)) {
            hp -= _self.dmg;
            flash = 4;
            array_push(_self.hit_list, id);
            _self.pierce--;
        }
    }
    if (pierce <= 0) instance_destroy();
}





