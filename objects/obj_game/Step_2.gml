if (instance_exists(obj_player)) {
    var _cam = view_camera[0];
    var _vw  = camera_get_view_width(_cam);
    var _vh  = camera_get_view_height(_cam);
    var _cx  = clamp(obj_player.x - _vw / 2, 0, room_width  - _vw);
    var _cy  = clamp(obj_player.y - _vh / 2, 0, room_height - _vh);
    camera_set_view_pos(_cam, _cx, _cy);
}if (instance_exists(obj_player)) {
    var _cam = view_camera[0];
    var _vw  = camera_get_view_width(_cam);
    var _vh  = camera_get_view_height(_cam);
    var _cx  = clamp(obj_player.x - _vw / 2, 0, room_width  - _vw);
    var _cy  = clamp(obj_player.y - _vh / 2, 0, room_height - _vh);
    camera_set_view_pos(_cam, _cx, _cy);
}/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




























