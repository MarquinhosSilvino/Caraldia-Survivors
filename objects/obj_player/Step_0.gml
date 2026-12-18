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
if (hp < hp_max) hp = min(hp_max, hp + regen); 

// disparo automático no inimigo mais próximo
fire_timer--;
if (fire_timer <= 0) {
    if (atacar()) fire_timer = fire_rate;
}



























