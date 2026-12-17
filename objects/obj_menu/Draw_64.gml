/// @description Inserir descrição aqui
// Você pode escrever seu c
draw_set_color(make_color_rgb(18, 14, 28));
draw_rectangle(0, 0, 1280, 720, false);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// título
draw_set_color(c_black);
draw_text_transformed(640 + 4, 160 + 4, titulo, 3.5, 3.5, 0);
draw_set_color(make_color_rgb(230, 190, 80));
draw_text_transformed(640, 160, titulo, 3.5, 3.5, 0);

// botões
for (var i = 0; i < array_length(opcoes); i++) {
    var _y = btn_y0 + i * (btn_h + btn_gap);
    var _ativo = (i == sel);

    draw_set_color(_ativo ? make_color_rgb(110, 40, 40) : make_color_rgb(45, 35, 60));
    draw_rectangle(btn_x, _y, btn_x + btn_w, _y + btn_h, false);
    draw_set_color(_ativo ? make_color_rgb(230, 190, 80) : c_gray);
    draw_rectangle(btn_x, _y, btn_x + btn_w, _y + btn_h, true);

    draw_set_color(_ativo ? c_white : c_ltgray);
    draw_text_transformed(640, _y + btn_h / 2, opcoes[i], 1.4, 1.4, 0);
}

if (aviso_t > 0) {
    draw_set_color(c_yellow);
    draw_text(640, 680, aviso);
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);














