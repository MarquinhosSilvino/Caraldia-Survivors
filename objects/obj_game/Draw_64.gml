/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor









if (instance_exists(obj_player)) {
    var _p = obj_player;

    // barra de XP (topo da tela)
    draw_set_color(c_black);
    draw_rectangle(0, 0, 1280, 22, false);
    draw_set_color(make_color_rgb(70, 140, 255));
    draw_rectangle(0, 0, 1280 * (_p.xp / _p.xp_next), 22, false);
    draw_set_color(c_white);
    draw_rectangle(0, 0, 1280, 22, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(640, 11, "Nível " + string(_p.level));

    // tempo
    var _s = floor(global.time / 60);
    draw_text(640, 44, string_format(_s div 60, 2, 0) + ":" + string_replace_all(string_format(_s mod 60, 2, 0), " ", "0"));
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
	
	draw_set_halign(fa_right);
draw_set_color(c_yellow);
draw_text(1260, 34, "Moedas: " + string(global.run_coins));
draw_set_color(c_white);
draw_set_halign(fa_left);
}

// ---- tela de level up ----
if (global.state == "levelup") {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(230, 190, 80));
    draw_text_transformed(640, 150, "NÍVEL AUMENTOU! Escolha uma habilidade", 2, 2, 0);

    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    for (var i = 0; i < array_length(choices); i++) {
        var _x = card_x0 + i * (card_w + card_gap);
        var _hover = point_in_rectangle(_mx, _my, _x, card_y, _x + card_w, card_y + card_h);

        draw_set_color(_hover ? make_color_rgb(90, 50, 110) : make_color_rgb(45, 35, 60));
        draw_rectangle(_x, card_y, _x + card_w, card_y + card_h, false);
        draw_set_color(_hover ? make_color_rgb(230, 190, 80) : c_gray);
        draw_rectangle(_x, card_y, _x + card_w, card_y + card_h, true);

        draw_set_color(c_white);
        draw_text_transformed(_x + card_w / 2, card_y + 50,  choices[i].name, 1.5, 1.5, 0);
        draw_set_color(c_ltgray);
        draw_text_ext(_x + card_w / 2, card_y + 130, choices[i].desc, 20, card_w - 30);
        draw_set_color(c_yellow);
        draw_text(_x + card_w / 2, card_y + card_h - 25, "[" + string(i + 1) + "]");
    }
}

// ---- pausa ----
if (global.state == "pause") {
    draw_set_alpha(0.6); draw_set_color(c_black);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(640, 320, "PAUSADO", 3, 3, 0);
    draw_text(640, 400, "ESC: continuar    M: menu");
}

// ---- game over ----
if (global.state == "gameover") {
    draw_set_alpha(0.7); draw_set_color(c_black);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_set_color(c_red);
    draw_text_transformed(640, 300, "VOCÊ MORREU", 3.5, 3.5, 0);
    draw_set_color(c_white);
    draw_text(640, 390, "Enter: voltar ao menu");
	draw_text(640, 430, "Moedas ganhas: " + string(global.last_run_coins) + "   Total: " + string(global.coins));
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);



















