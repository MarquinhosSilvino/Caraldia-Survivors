var _n  = array_length(opcoes);
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// teclado
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) sel = (sel + 1) mod _n;
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) sel = (sel - 1 + _n) mod _n;
if (keyboard_check_pressed(vk_enter)) acao(sel);

// mouse
var _moveu = (_mx != mx_prev || _my != my_prev);
for (var i = 0; i < _n; i++) {
    var _y = btn_y0 + i * (btn_h + btn_gap);
    if (point_in_rectangle(_mx, _my, btn_x, _y, btn_x + btn_w, _y + btn_h)) {
        if (_moveu) sel = i;
        if (mouse_check_button_pressed(mb_left)) acao(i);
    }
}
mx_prev = _mx;
my_prev = _my;

if (aviso_t > 0) aviso_t--;/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























