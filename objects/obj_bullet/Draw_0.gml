if (sprite_index != -1) {
    draw_self();
} else if (kind == "arrow") {
    draw_set_color(make_color_rgb(200, 150, 80));
    draw_line_width(x - lengthdir_x(18, dir), y - lengthdir_y(18, dir),
                    x + lengthdir_x(18, dir), y + lengthdir_y(18, dir), 4);
    draw_set_color(c_white);
} else {
    draw_set_color(kind == "orb" ? c_fuchsia : c_yellow);
    draw_circle(x, y, radius, false);
    draw_set_color(c_white);
}

