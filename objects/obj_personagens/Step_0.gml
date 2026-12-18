if (aviso_t > 0) aviso_t--;

if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);
if (keyboard_check_pressed(vk_enter))  room_goto(rm_historia);

if (mouse_check_button_pressed(mb_left)) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    // cards
    for (var i = 0; i < array_length(global.chars); i++) {
        var _cx = x0 + (i mod cols) * (card_w + gap);
        var _cy = y0 + (i div cols) * (card_h + gap);

        if (point_in_rectangle(_mx, _my, _cx, _cy, _cx + card_w, _cy + card_h)) {
            var _c = global.chars[i];
            if (_c.unlocked) {
                global.char_sel = i;
            } else if (global.coins >= _c.price) {
                global.coins -= _c.price;
                _c.unlocked   = true;
                global.char_sel = i;
                save_game();
                aviso = "Desbloqueado: " + _c.name + "!";
                aviso_t = 120;
            } else {
                aviso = "Moedas insuficientes!";
                aviso_t = 120;
            }
        }
    }

    // botões
    if (point_in_rectangle(_mx, _my, btn_voltar.x, btn_voltar.y, btn_voltar.x + btn_voltar.w, btn_voltar.y + btn_voltar.h)) room_goto(rm_menu);
    if (point_in_rectangle(_mx, _my, btn_comecar.x, btn_comecar.y, btn_comecar.x + btn_comecar.w, btn_comecar.y + btn_comecar.h)) room_goto(rm_historia);
}





















