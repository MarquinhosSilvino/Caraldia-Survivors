// =====================================================================
//  scr_personagens  (SCRIPT ÚNICO - substitui scr_personagens E scr_upgrades)
//  Regra: aqui dentro NÃO existe código solto, só funções.
// =====================================================================


// ---------------------------------------------------------------------
//  INICIALIZAÇÃO (chame personagens_init(); nos eventos Create)
// ---------------------------------------------------------------------
function personagens_init() {
    if (variable_global_exists("chars")) return;

    global.coins          = 0;   // moedas guardadas (salvas)
    global.run_coins      = 0;   // moedas da partida atual
    global.last_run_coins = 0;
    global.coin_pity      = 0;   // proteção contra azar
    global.char_sel       = 0;   // personagem escolhido

    // atk: "melee" | "arrow" | "orb" | "basic"
    // spr: troque -1 pelo sprite quando tiver (ex.: spr: spr_guerreiro)
    global.chars = [
        // ---- JOGÁVEIS DESDE O INÍCIO ----
        { name: "Barkatath", desc: "Golpe em arco corpo a corpo. Muita vida.",
          atk: "melee", hp: 140, spd: 3.8, fire_rate: 45, dmg: 18, range: 150, proj_speed: 0,
          price: 0, unlocked: true, col: c_red, spr: -1 },

        { name: "Kaella", desc: "Flechas rápidas que atravessam inimigos.",
          atk: "arrow", hp: 90, spd: 4.6, fire_rate: 30, dmg: 9, range: 750, proj_speed: 14,
          price: 0, unlocked: true, col: c_lime, spr: -1 },

        { name: "Liora", desc: "Orbe mágico que explode em área.",
          atk: "orb", hp: 80, spd: 4.0, fire_rate: 70, dmg: 14, range: 650, proj_speed: 8,
          price: 0, unlocked: true, col: c_aqua, spr: -1 },

        // ---- BLOQUEADOS (nomes e poderes provisórios) ----
        { name: "Silvo de Peyrac Peyran", desc: "(poder a definir)",
          atk: "basic", hp: 85, spd: 5.0, fire_rate: 35, dmg: 8, range: 600, proj_speed: 11,
          price: 100, unlocked: false, col: c_gray, spr: -1 },

        { name: "Bardo", desc: "Vou fugir pro bosque",
          atk: "basic", hp: 110, spd: 3.8, fire_rate: 55, dmg: 10, range: 600, proj_speed: 10,
          price: 200, unlocked: false, col: c_white, spr: -1 },

        { name: "General Linguica", desc: "(poder a definir)",
          atk: "basic", hp: 90, spd: 3.8, fire_rate: 60, dmg: 12, range: 600, proj_speed: 9,
          price: 350, unlocked: false, col: c_purple, spr: -1 },

        { name: "Rei ELTON", desc: "(poder a definir)",
          atk: "basic", hp: 150, spd: 3.4, fire_rate: 60, dmg: 14, range: 600, proj_speed: 9,
          price: 500, unlocked: false, col: c_yellow, spr: -1 },

        { name: "Motrius", desc: "(poder a definir)",
          atk: "basic", hp: 100, spd: 4.0, fire_rate: 50, dmg: 10, range: 600, proj_speed: 10,
          price: 750, unlocked: false, col: c_green, spr: -1 },

        { name: "Bárbaro", desc: "(poder a definir)",
          atk: "basic", hp: 170, spd: 3.6, fire_rate: 55, dmg: 16, range: 600, proj_speed: 9,
          price: 1000, unlocked: false, col: c_orange, spr: -1 },

        { name: "Alisan Al Bingola", desc: "(poder a definir)",
          atk: "basic", hp: 95, spd: 4.2, fire_rate: 45, dmg: 9, range: 600, proj_speed: 10,
          price: 1500, unlocked: false, col: c_fuchsia, spr: -1 }
    ];

    upgrades_init();
    load_game();
}


// ---------------------------------------------------------------------
//  MELHORIAS PERMANENTES (Arsenal da Vanguarda)
// ---------------------------------------------------------------------
function upgrades_init() {
    if (variable_global_exists("upgrades")) return;

    // key: identificador | per: bônus por nível | pct: mostra como % |
    // suf: texto depois do número | max: nível máximo |
    // base: custo do nível 1 | grow: quanto o custo multiplica por nível
    global.upgrades = [
        { key: "vel", name: "Velocidade", desc: "Aumenta a velocidade de movimento.",
          per: 0.15, pct: false, suf: " vel", max: 10, base: 40, grow: 1.25, level: 0 },

        { key: "dano", name: "Dano", desc: "Aumenta o dano de todos os ataques.",
          per: 0.08, pct: true, suf: "", max: 10, base: 60, grow: 1.25, level: 0 },

        { key: "crit", name: "Chance de crítico", desc: "Chance de causar o dobro de dano.",
          per: 0.02, pct: true, suf: "", max: 15, base: 80, grow: 1.22, level: 0 },

        { key: "vida", name: "Vida por nível", desc: "Vida máxima extra a cada level up.",
          per: 1, pct: false, suf: " HP", max: 10, base: 50, grow: 1.25, level: 0 },

        { key: "recarga", name: "Recarga do ataque", desc: "Diminui o tempo entre os ataques.",
          per: 0.03, pct: true, suf: "", max: 10, base: 70, grow: 1.25, level: 0 },

        { key: "regen", name: "Regeneração de vida", desc: "Recupera vida aos poucos.",
          per: 0.2, pct: false, suf: " HP/s", max: 10, base: 60, grow: 1.25, level: 0 },

        { key: "xp", name: "Ganho de XP", desc: "Mais XP por gema coletada.",
          per: 0.05, pct: true, suf: "", max: 10, base: 50, grow: 1.25, level: 0 },

        { key: "moeda", name: "Ganho de moedas", desc: "Mais valor por moeda coletada.",
          per: 0.05, pct: true, suf: "", max: 10, base: 80, grow: 1.25, level: 0 },

        { key: "coleta", name: "Alcance de coleta", desc: "Atrai gemas e moedas de mais longe.",
          per: 0.10, pct: true, suf: "", max: 10, base: 40, grow: 1.25, level: 0 }
    ];
}

// Bônus total de uma melhoria (nível x bônus por nível)
function upg_bonus(_key) {
    personagens_init();
    for (var i = 0; i < array_length(global.upgrades); i++) {
        var _u = global.upgrades[i];
        if (_u.key == _key) return _u.level * _u.per;
    }
    return 0;
}

// Custo do próximo nível (-1 se já está no máximo)
function upg_cost(_i) {
    var _u = global.upgrades[_i];
    if (_u.level >= _u.max) return -1;
    return floor(_u.base * power(_u.grow, _u.level));
}

// Texto do bônus atual, ex.: "+16%" ou "+0.45 vel"
function upg_texto(_i) {
    var _u = global.upgrades[_i];
    var _v = _u.per * _u.level;
    if (_u.pct) return "+" + string(round(_v * 100)) + "%";
    return "+" + string(_v) + _u.suf;
}

// Tenta comprar; devolve uma mensagem para mostrar na tela
function upg_comprar(_i) {
    var _u = global.upgrades[_i];
    var _c = upg_cost(_i);
    if (_c == -1)          return "Nível máximo!";
    if (global.coins < _c) return "Moedas insuficientes!";
    global.coins -= _c;
    _u.level++;
    save_game();
    return "Melhoria comprada: " + _u.name + "!";
}


// ---------------------------------------------------------------------
//  SAVE / LOAD
// ---------------------------------------------------------------------
function save_game() {
    ini_open("save.ini");

    ini_write_real("geral", "moedas", global.coins);

    for (var i = 0; i < array_length(global.chars); i++) {
        ini_write_real("desbloqueados", string(i), global.chars[i].unlocked ? 1 : 0);
    }

    for (var j = 0; j < array_length(global.upgrades); j++) {
        ini_write_real("melhorias", global.upgrades[j].key, global.upgrades[j].level);
    }

    ini_close();
}

function load_game() {
    ini_open("save.ini");

    global.coins = ini_read_real("geral", "moedas", 0);

    for (var i = 0; i < array_length(global.chars); i++) {
        var _c = global.chars[i];
        if (_c.price > 0) {
            _c.unlocked = (ini_read_real("desbloqueados", string(i), 0) == 1);
        }
    }

    for (var j = 0; j < array_length(global.upgrades); j++) {
        global.upgrades[j].level = ini_read_real("melhorias", global.upgrades[j].key, 0);
    }

    ini_close();
}


// ---------------------------------------------------------------------
//  MOEDAS
// ---------------------------------------------------------------------

// Passa as moedas da partida para o total e salva
function salvar_run() {
    global.last_run_coins = global.run_coins;
    global.coins         += global.run_coins;
    global.run_coins      = 0;
    save_game();
}

// Chance de dropar moeda, com sorte do player e proteção contra azar (pity)
function dropar_moeda(_x, _y, _chance, _valor) {
    var _luck = 1;
    if (instance_exists(obj_player)) _luck = obj_player.luck;

    var _c = _chance * _luck + global.coin_pity;

    if (random(1) < _c) {
        var _m = instance_create_layer(_x + irandom_range(-14, 14), _y + irandom_range(-14, 14), "Instances", obj_coin);
        _m.value = _valor;
        global.coin_pity = 0;
    } else {
        global.coin_pity = min(global.coin_pity + 0.005, 0.20);
    }
}
