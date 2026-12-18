kind     = "basic";   // basic | arrow | orb
dir      = 0;
spd      = 8;
dmg      = 10;
radius   = 12;
life     = 90;
pierce   = 1;
aoe      = 0;
hit_list = [];

ja_acertou = function(_id) {
    for (var i = 0; i < array_length(hit_list); i++) {
        if (hit_list[i] == _id) return true;
    }
    return false;
}

explodir = function() {
    var _self = id;
    with (obj_enemy) {
        if (point_distance(x, y, _self.x, _self.y) < _self.aoe + radius) {
            hp -= _self.dmg;
            flash = 4;
        }
    }
    var _f = instance_create_layer(x, y, "Instances", obj_fx);
    _f.kind = "boom";
    _f.r    = aoe;
    instance_destroy();
}







