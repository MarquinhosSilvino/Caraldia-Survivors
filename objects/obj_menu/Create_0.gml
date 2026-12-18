  /// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




personagens_init();


randomize();
display_set_gui_size(1280, 720);

titulo  = "Caraldia Survivors";
opcoes  = ["Jogar", "Opcoes", "Arsenal de armas", "Buffs de Zebedeu", "Sair"];
sel     = 0;
btn_w   = 440;
btn_h   = 56;
btn_x   = (1280 - btn_w) / 2;
btn_y0  = 300;
btn_gap = 16;
aviso   = "";
aviso_t = 0;
mx_prev = -1;
my_prev = -1;

acao = function(_i) {
    switch (_i) {
        case 0: room_goto(rm_personagens); break;
		case 2: room_goto(rm_arsenal); break;
        case 4: game_end(); break;
        default:
            aviso   = "Em breve...";
            aviso_t = 90;
            break;
    }
}





















