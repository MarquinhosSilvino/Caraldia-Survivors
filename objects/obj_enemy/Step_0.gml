if (global.state != "playing") exit;
if (!instance_exists(obj_player)) exit;

var _d = point_direction(x, y, obj_player.x, obj_player.y);
x += lengthdir_x(spd, _d);
y += lengthdir_y(spd, _d);

if (flash > 0) flash--;

// dano por contato
if (point_distance(x, y, obj_player.x, obj_player.y) < radius + obj_player.radius) {
    obj_player.take_damage(dmg);
}

// morte
if (hp <= 0) {
    instance_create_layer(x, y, "Instances", obj_gem);
    dropar_moeda(x, y, coin_chance, coin_value);
    instance_destroy();
}














