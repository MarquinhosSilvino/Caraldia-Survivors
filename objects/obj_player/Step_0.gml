if (global.state != "playing") exit;

// movimento (WASD ou setas)
var _dx = (keyboard_check(ord("D")) || keyboard_check(vk_right)) - (keyboard_check(ord("A")) || keyboard_check(vk_left));
var _dy = (keyboard_check(ord("S")) || keyboard_check(vk_down))  - (keyboard_check(ord("W")) || keyboard_check(vk_up));

if (_dx != 0 || _dy != 0) {
    face_dir = point_direction(0, 0, _dx, _dy);
    x += lengthdir_x(spd, face_dir);
    y += lengthdir_y(spd, face_dir);
}
x = clamp(x, radius, room_width - radius);
y = clamp(y, radius, room_height - radius);

if (invuln > 0) invuln--;

// disparo automático no inimigo mais próximo
fire_timer--;
if (fire_timer <= 0) {
    var _alvo = instance_nearest(x, y, obj_enemy);
    if (_alvo != noone && point_distance(x, y, _alvo.x, _alvo.y) <= range) {
        var _b = instance_create_layer(x, y, "Instances", obj_bullet);
        _b.dir = point_direction(x, y, _alvo.x, _alvo.y);
        _b.dmg = dmg;
        _b.spd = proj_speed;
        fire_timer = fire_rate;
    }
}/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























