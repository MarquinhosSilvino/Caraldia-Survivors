
radius   = 32;
spd      = 4;

hp_max   = 100;
hp       = hp_max;
invuln   = 0;       // frames de invulnerabilidade após dano

level    = 1;
xp       = 0;
xp_next  = 5;
magnet   = 90;      // raio de atração das gemas

fire_rate  = 50;    // steps entre disparos
fire_timer = 0;
dmg        = 10;
proj_speed = 10;
range      = 600;   // alcance para mirar em inimigos

face_dir = 0;       // última direção de movimento

take_damage = function(_d) {
    if (invuln > 0) return;
    hp -= _d;
    invuln = 30;
    if (hp <= 0) {
        hp = 0;
        global.state = "gameover";
    }
}

add_xp = function(_v) {
    xp += _v;
    while (xp >= xp_next) {
        xp -= xp_next;
        level++;
        xp_next = floor(xp_next * 1.35) + 3;
        global.pending_levels++;
    }
}









