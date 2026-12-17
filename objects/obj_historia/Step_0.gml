var _texto = paginas[pagina];
var _len   = string_length(_texto);

if (char_count < _len) char_count += vel;

var _avancar = keyboard_check_pressed(vk_enter)
            || keyboard_check_pressed(vk_space)
            || mouse_check_button_pressed(mb_left);

if (_avancar) {
    if (char_count < _len) {
        char_count = _len; // termina de escrever na hora
    } else if (pagina >= array_length(paginas) - 1) {
        room_goto(rm_game); // acabou a história
    } else {
        pagina++;
        char_count = 0;
    }
}

// pular a história inteira
if (keyboard_check_pressed(vk_enter)) room_goto(rm_game);/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























