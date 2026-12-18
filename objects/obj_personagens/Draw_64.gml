draw_set_font(fnt_jogo);
draw_set_color(make_color_rgb(18, 14, 28));
draw_rectangle(0, 0, 1280, 720, false);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(230, 190, 80));
draw_text_transformed(640, 55, "Escolha seu herói", 2.5, 2.5, 0);

draw_set_halign(fa_right);
draw_set_color(c_yellow);
draw_text_transformed(1240, 55, "Moedas: " + string(global.coins), 1.5, 1.5, 0);

// cards
for (var i = 0; i < array_length(global.chars); i++) {
    var _c  = global.chars[i];
    var _cx = x0 + (i mod cols) * (card_w + gap);
    var _cy = y0 + (i div cols) * (card_h + gap);
    var _sel = (i == global.char_sel);

    draw_set_color(make_color_rgb(45, 35, 60));
    draw_rectangle(_cx, _cy, _cx + card_w, _cy + card_h, false);

    // retrato (círculo colorido ou sprite)
    if (_c.spr != -1) {
        draw_sprite(_c.spr, 0, _cx + card_w / 2, _cy + 70);
    } else {
        draw_set_color(_c.col);
        draw_circle(_cx + card_w / 2, _cy + 70, 40, false);
    }

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(_cx + card_w / 2, _cy + 140, _c.name, 1.3, 1.3, 0);
    draw_set_color(c_ltgray);
    draw_text_ext(_cx + card_w / 2, _cy + 178, _c.desc, 16, card_w - 20);

    // escurece se bloqueado
    if (!_c.unlocked) {
        draw_set_alpha(0.55);
        draw_set_color(c_black);
        draw_rectangle(_cx, _cy, _cx + card_w, _cy + card_h, false);
        draw_set_alpha(1);
        draw_set_color(c_yellow);
        draw_text(_cx + card_w / 2, _cy + card_h - 22, "BLOQUEADO - " + string(_c.price) + " moedas");
    } else if (_sel) {
        draw_set_color(c_lime);
        draw_text(_cx + card_w / 2, _cy + card_h - 22, "SELECIONADO");
    }

    draw_set_color(_sel ? make_color_rgb(230, 190, 80) : c_gray);
    draw_rectangle(_cx, _cy, _cx + card_w, _cy + card_h, true);
    if (_sel) draw_rectangle(_cx + 1, _cy + 1, _cx + card_w - 1, _cy + card_h - 1, true);
}

// botões
var _b = btn_voltar;
draw_set_color(make_color_rgb(60, 45, 80));
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, false);
draw_set_color(c_white);
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, true);
draw_set_halign(fa_center); draw_set_valign(fa_middle);
draw_text(_b.x + _b.w / 2, _b.y + _b.h / 2, "Voltar (Esc)");

_b = btn_comecar;
draw_set_color(make_color_rgb(110, 40, 40));
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, false);
draw_set_color(make_color_rgb(230, 190, 80));
draw_rectangle(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, true);
draw_set_color(c_white);
draw_text(_b.x + _b.w / 2, _b.y + _b.h / 2, "Começar (Enter)");

if (aviso_t > 0) {
    draw_set_color(c_yellow);
    draw_text(640, 675, aviso);
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);





















