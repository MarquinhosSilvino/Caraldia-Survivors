if (sprite_index != -1) {
    draw_self();
} else {
    draw_set_color(flash > 0 ? c_white : c_red);
    draw_circle(x, y, radius, false);
    draw_set_color(c_white);
}








