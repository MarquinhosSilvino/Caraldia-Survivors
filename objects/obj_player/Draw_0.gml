var _alpha = (invuln > 0 && (invuln div 3) mod 2 == 0) ? 0.4 : 1;
draw_set_alpha(_alpha);
if (sprite_index != -1) {
    draw_self();
} else {
    draw_set_color(char_col);
    draw_circle(x, y, radius, false);
}
draw_set_alpha(1);

var _half = (sprite_index != -1) ? sprite_height / 2 : radius;
var _w = 90, _h = 10;
var _bx = x - _w / 2;
var _by = y + _half + 10;

draw_set_color(c_dkgray);
draw_rectangle(_bx, _by, _bx + _w, _by + _h, false);
draw_set_color(c_lime);
draw_rectangle(_bx, _by, _bx + _w * (hp / hp_max), _by + _h, false);
draw_set_color(c_black);
draw_rectangle(_bx, _by, _bx + _w, _by + _h, true);
draw_set_color(c_white);/// @description Inserir descrição aqui



























