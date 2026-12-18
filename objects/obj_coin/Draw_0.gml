if (sprite_index != -1) {
    draw_self();
} else {
    draw_set_color(c_yellow);
    draw_circle(x, y, radius, false);
    draw_set_color(c_orange);
    draw_circle(x, y, radius, true);
    draw_set_color(c_white);
}

















