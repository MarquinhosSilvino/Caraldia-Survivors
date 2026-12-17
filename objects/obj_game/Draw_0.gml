var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam);
var _vy = camera_get_view_y(_cam);
var _vw = camera_get_view_width(_cam);
var _vh = camera_get_view_height(_cam);

draw_set_color(make_color_rgb(24, 26, 34));
draw_rectangle(_vx, _vy, _vx + _vw, _vy + _vh, false);

draw_set_color(make_color_rgb(40, 44, 58));
var _g = 128;
for (var xx = floor(_vx / _g) * _g; xx < _vx + _vw + _g; xx += _g) draw_line(xx, _vy, xx, _vy + _vh);
for (var yy = floor(_vy / _g) * _g; yy < _vy + _vh + _g; yy += _g) draw_line(_vx, yy, _vx + _vw, yy);

draw_set_color(c_white);/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























