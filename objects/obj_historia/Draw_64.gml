/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
draw_set_color(c_black);
draw_rectangle(0, 0, 1280, 720, false);

var _texto = paginas[pagina];
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text_ext_transformed(160, 200, string_copy(_texto, 1, floor(char_count)), 40, 900, 1.2, 1.2, 0);

// dica piscando quando o texto termina
draw_set_halign(fa_center);
if (char_count >= string_length(_texto) && (current_time div 500) mod 2 == 0) {
    draw_set_color(c_yellow);
    draw_text(640, 640, "Enter / clique para continuar");
}
draw_set_color(c_gray);
draw_text(640, 685, "Esc: pular");

draw_set_color(c_white);
draw_set_halign(fa_left);



























