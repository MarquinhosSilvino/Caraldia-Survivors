if (aviso_t > 0) aviso_t--;
if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);

if (mouse_check_button_pressed(mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    for (var i = 0; i < array_length(global.upgrades); i++) {
        var _cx = (i < 5) ? x0 : x1;
        var _cy = y0 + (i mod 5) * (card_h + gap);
        if (point_in_rectangle(_mx, _my, _cx, _cy, _cx + card_w, _cy + card_h)) {
            aviso   = upg_comprar(i);
            aviso_t = 120;
        }
    }

    if (point_in_rectangle(_mx, _my, btn_voltar.x, btn_voltar.y, btn_voltar.x + btn_voltar.w, btn_voltar.y + btn_voltar.h)) {
        room_goto(rm_menu);
    }
}/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























