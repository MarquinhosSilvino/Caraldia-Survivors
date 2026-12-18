display_set_gui_size(1280, 720);
depth = 1000; // desenha o chão atrás de tudo

global.state          = "playing"; // playing | levelup | pause | gameover
global.pending_levels = 0;
global.time           = 0;         // em steps

spawn_timer = 60;
max_enemies = 300;
choices     = [];

// ---- POOL DE HABILIDADES (slots vazios por enquanto) ----
// Para criar uma habilidade real, troque o corpo de apply.
// Ex.: apply: function() { with (obj_player) fire_rate = max(10, fire_rate - 8); }
skill_pool = [
    { name: "Habilidade 1", desc: "(slot vazio)", apply: function() { } },
    { name: "Habilidade 2", desc: "(slot vazio)", apply: function() { } },
    { name: "Habilidade 3", desc: "(slot vazio)", apply: function() { } }
];

// sorteia até 3 habilidades diferentes e abre a tela
open_levelup = function() {
    choices = [];
    var _tmp = [];
    array_copy(_tmp, 0, skill_pool, 0, array_length(skill_pool));
    var _n = min(3, array_length(_tmp));
    repeat (_n) {
        var _i = irandom(array_length(_tmp) - 1);
        array_push(choices, _tmp[_i]);
        array_delete(_tmp, _i, 1);
    }
    global.state = "levelup";
}

// card layout
card_w = 300;
card_h = 260;
card_gap = 40;
card_x0 = (1280 - (3 * card_w + 2 * card_gap)) / 2;
card_y  = 230;/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

personagens_init();
global.run_coins = 0;
global.coin_pity = 0;


























