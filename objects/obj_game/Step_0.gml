// pausa
if (keyboard_check_pressed(vk_escape)) {
    if (global.state == "playing") global.state = "pause";
    else if (global.state == "pause") global.state = "playing";
	if (global.state == "pause" && keyboard_check_pressed(ord("M"))) {
    salvar_run();
    room_goto(rm_menu);
} 
}
if (global.state == "pause" && keyboard_check_pressed(ord("M"))) room_goto(rm_menu);

// game over
if (global.state == "gameover" && keyboard_check_pressed(vk_enter)) room_goto(rm_menu);

// escolha de habilidade
if (global.state == "levelup") {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    for (var i = 0; i < array_length(choices); i++) {
        var _x = card_x0 + i * (card_w + card_gap);
        var _clicou = mouse_check_button_pressed(mb_left)
                      && point_in_rectangle(_mx, _my, _x, card_y, _x + card_w, card_y + card_h);
        var _tecla  = keyboard_check_pressed(ord("1") + i);
        if (_clicou || _tecla) {
            choices[i].apply();
            global.state = "playing";
            break;
        }
    }
}

if (global.state != "playing") exit;

global.time++;

// próximo level pendente
if (global.pending_levels > 0) {
    global.pending_levels--;
    open_levelup();
    exit;
}

// ---- SPAWN FORA DA VISÃO ----
spawn_timer--;
if (spawn_timer <= 0 && instance_exists(obj_player)) {
    var _seg      = global.time / 60;
    spawn_timer   = max(12, 70 - _seg * 0.5);
    var _qtd      = 1 + floor(_seg / 30);

    var _cam = view_camera[0];
    var _vw  = camera_get_view_width(_cam);
    var _vh  = camera_get_view_height(_cam);
    var _cx  = camera_get_view_x(_cam) + _vw / 2;
    var _cy  = camera_get_view_y(_cam) + _vh / 2;
    var _dist = point_distance(0, 0, _vw / 2, _vh / 2) + 64; // além do canto da tela

    repeat (_qtd) {
        if (instance_number(obj_enemy) >= max_enemies) break;
        repeat (10) { // tenta achar um ponto dentro da room
            var _ang = random(360);
            var _sx  = _cx + lengthdir_x(_dist, _ang);
            var _sy  = _cy + lengthdir_y(_dist, _ang);
            if (_sx > 16 && _sx < room_width - 16 && _sy > 16 && _sy < room_height - 16) {
                instance_create_layer(_sx, _sy, "Instances", obj_enemy);
                break;
            }
        }
    }
} // @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























