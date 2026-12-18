

personagens_init();   // chama o script feito

// ----- personagem escolhido -----
var _c = global.chars[global.char_sel];

atk        = _c.atk;
proj_speed = _c.proj_speed;
range      = _c.range;
char_col   = _c.col;
if (_c.spr != -1) sprite_index = _c.spr;

// ----- stats base + melhorias compradas no Arsenal -----
spd          = _c.spd + upg_bonus("vel");
dmg          = _c.dmg * (1 + upg_bonus("dano"));
crit_chance  = upg_bonus("crit");
crit_mult    = 2;
hp_per_level = upg_bonus("vida");                          // vida máx. extra por level up
fire_rate    = max(8, _c.fire_rate * (1 - upg_bonus("recarga")));
regen        = upg_bonus("regen") / 60;                    // HP por step
xp_mult      = 1 + upg_bonus("xp");
coin_mult    = 1 + upg_bonus("moeda");
magnet       = 140 * (1 + upg_bonus("coleta"));            // alcance de coleta

hp_max = _c.hp;
hp     = hp_max;

// ----- gerais (mantenha o radius que você já ajustou) -----
radius     = 32;
luck       = 1;
invuln     = 0;
fire_timer = 0;
face_dir   = 0;

level   = 1;
xp      = 0;
xp_next = 5;

take_damage = function(_d) {
    if (invuln > 0) return;
    hp -= _d;
    invuln = 30;
    if (hp <= 0) {
        hp = 0;
        global.state = "gameover";
        salvar_run();
    }
}

add_xp = function(_v) {
    xp += _v * xp_mult;
    while (xp >= xp_next) {
        xp -= xp_next;
        level++;
        xp_next = floor(xp_next * 1.35) + 3;
        global.pending_levels++;

        // melhoria "vida por nível"
        hp_max += hp_per_level;
        hp = min(hp_max, hp + hp_per_level);
    }
}

// Dano de um ataque, já considerando crítico
rolar_dano = function() {
    if (random(1) < crit_chance) return dmg * crit_mult;
    return dmg;
}

// Ataque: retorna true se atacou
atacar = function() {
    var _alvo = instance_nearest(x, y, obj_enemy);
    if (_alvo == noone) return false;
    if (point_distance(x, y, _alvo.x, _alvo.y) > range) return false;

    var _dir = point_direction(x, y, _alvo.x, _alvo.y);
    var _d   = rolar_dano();

    switch (atk) {
        case "melee":
            var _arc = 140;
            with (obj_enemy) {
                if (point_distance(x, y, other.x, other.y) < other.range + radius) {
                    var _a = abs(angle_difference(point_direction(other.x, other.y, x, y), _dir));
                    if (_a <= _arc / 2) { hp -= _d; flash = 4; }
                }
            }
            var _f = instance_create_layer(x, y, "Instances", obj_fx);
            _f.kind = "slash"; _f.dir = _dir; _f.r = range; _f.arc = _arc;
            break;

        case "arrow":
            var _b1 = instance_create_layer(x, y, "Instances", obj_bullet);
            _b1.kind = "arrow"; _b1.dir = _dir; _b1.dmg = _d; _b1.spd = proj_speed;
            _b1.pierce = 3; _b1.radius = 10; _b1.life = 80;
            break;

        case "orb":
            var _b2 = instance_create_layer(x, y, "Instances", obj_bullet);
            _b2.kind = "orb"; _b2.dir = _dir; _b2.dmg = _d; _b2.spd = proj_speed;
            _b2.aoe = 110; _b2.radius = 16; _b2.life = 90;
            break;

        default: // "basic"
            var _b3 = instance_create_layer(x, y, "Instances", obj_bullet);
            _b3.dir = _dir; _b3.dmg = _d; _b3.spd = proj_speed;
            break;
    }
    return true;
}