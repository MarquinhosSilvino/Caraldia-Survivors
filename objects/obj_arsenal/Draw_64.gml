draw_set_font(fnt_jogo);
draw_set_color(make_color_rgb(18, 14, 28));
draw_rectangle(0, 0, 1280, 720, false);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(230, 190, 80));
draw_text_transformed(640, 55, "Arsenal da Vanguarda", 2.5, 2.5, 0);

draw_set_halign(fa_right);
draw_set_color(c_yellow);
draw_text_transformed(1240, 55, "Moedas: " + string(global.coins), 1.5, 1.5, 0);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

for (var i = 0; i < array_length(global.upgrades); i++) {
    var _u  = global.upgrades[i];
    var _cx = (i < 5) ? x0 : x1;
    var _cy = y0 + (i mod 5) * (card_h + gap);
    var _hover = point_in_rectangle(_mx, _my, _cx, _cy, _cx + card_w, _cy + card_h);
    var _custo = upg_cost(i);

    draw_set_color(_hover ? make_color_rgb(70, 50, 95) : make_color_rgb(45, 35, 60));
    draw_rectangle(_cx, _cy, _cx + card_w, _cy + card_h, false);
    draw_set_color(_hover ? make_color_rgb(230, 190, 80) : c_gray);
    draw_rectangle(_cx, _cy, _cx + card_w, _cy + card_h, true);

    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(_cx + 16, _cy + 22, _u.name, 1.3, 1.3, 0);
    draw_set_color(c_ltgray);
    draw_text(_cx + 16, _cy + 48, _u.desc);
    draw_set_color(c_aqua);
    draw_text(_cx + 16, _cy + 70, "Nível " + string(_u.level) + "/" + string(_u.max) + "   Atual: " + upg_texto(i));

    // preço
    draw_set_halign(fa_right);
    if (_custo == -1) {
        draw_set_color(c_lime);
        draw_text_transformed(_cx + card_w - 16, _cy + card_h / 2, "MÁX", 1.4, 1.4, 0);
    } else {
        draw_set_color(global.coins >= _custo ? c_lime : c_red);
        draw_text_transformed(_cx + card_w - 16, _cy + card_h / 2, string(_custo) + " moedas", 1.3, 1.3, 0);
    }
}

// botão voltar
var _b = btn_voltar;
draw_set_color(make_color_rgb(60, 45, 80));
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, false);
draw_set_color(c_white);
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, true);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_b.x + _b.w / 2, _b.y + _b.h / 2, "Voltar (Esc)");

if (aviso_t > 0) {
    draw_set_color(c_yellow);
    draw_text(640, 675, aviso);
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);















