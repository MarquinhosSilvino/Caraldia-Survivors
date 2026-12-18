// ----- stats do personagem escolhido -----
var _c = global.chars[global.char_sel];

atk        = _c.atk;
hp_max     = _c.hp;
hp         = hp_max;
spd        = _c.spd;
fire_rate  = _c.fire_rate;
dmg        = _c.dmg;
range      = _c.range;
proj_speed = _c.proj_speed;
if (_c.spr != -1) sprite_index = _c.spr;
char_col   = _c.col;

// ----- gerais (mantenha o radius que você já ajustou) -----
radius     = 32;
luck       = 1;       // multiplica a chance de moeda
invuln     = 0;
fire_timer = 0;
face_dir   = 0;

level   = 1;
xp      = 0;
xp_next = 5;
magnet  = 140;

take_damage = function(_d) {
    if (invuln > 0) return;
    hp -= _d;
    invuln = 30;
    if (hp <= 0) {
        hp = 0;
        global.state = "gameover";
        salvar_run();   // guarda as moedas da partida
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

// Ataque: retorna true se atacou
atacar = function() {
    var _alvo = instance_nearest(x, y, obj_enemy);
    if (_alvo == noone) return false;
    if (point_distance(x, y, _alvo.x, _alvo.y) > range) return false;

    var _dir = point_direction(x, y, _alvo.x, _alvo.y);

    switch (atk) {
        case "melee":
            var _arc = 140;
            with (obj_enemy) {
                if (point_distance(x, y, other.x, other.y) < other.range + radius) {
                    var _a = abs(angle_difference(point_direction(other.x, other.y, x, y), _dir));
                    if (_a <= _arc / 2) { hp -= other.dmg; flash = 4; }
                }
            }
            var _f = instance_create_layer(x, y, "Instances", obj_fx);
            _f.kind = "slash"; _f.dir = _dir; _f.r = range; _f.arc = _arc;
            break;

        case "arrow":
            var _b = instance_create_layer(x, y, "Instances", obj_bullet);
            _b.kind = "arrow"; _b.dir = _dir; _b.dmg = dmg; _b.spd = proj_speed;
            _b.pierce = 3; _b.radius = 10; _b.life = 80;
            break;

        case "orb":
            var _b = instance_create_layer(x, y, "Instances", obj_bullet);
            _b.kind = "orb"; _b.dir = _dir; _b.dmg = dmg; _b.spd = proj_speed;
            _b.aoe = 110; _b.radius = 16; _b.life = 90;
            break;

        default: // "basic"
            var _b = instance_create_layer(x, y, "Instances", obj_bullet);
            _b.dir = _dir; _b.dmg = dmg; _b.spd = proj_speed;
            break;
    }
    return true;
}


