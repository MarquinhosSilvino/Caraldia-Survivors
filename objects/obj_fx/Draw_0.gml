


var _t = life / max_life;
draw_set_alpha(0.6 * _t);

if (kind == "slash") {
    draw_set_color(c_white);
    draw_primitive_begin(pr_trianglefan);
    draw_vertex(x, y);
    for (var a = -arc / 2; a <= arc / 2; a += 10) {
        draw_vertex(x + lengthdir_x(r, dir + a), y + lengthdir_y(r, dir + a));
    }
    draw_primitive_end();
} else {
    draw_set_color(c_fuchsia);
    draw_circle(x, y, r * (1.1 - 0.4 * _t), false);
}

draw_set_alpha(1);
draw_set_color(c_white);












