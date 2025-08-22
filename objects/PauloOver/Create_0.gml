
tempo_espera = 0.15 * room_speed;
tempo_passado = 0;
frame_atual = 0;

sprites_pensando = [
    coi_e_0001,
    coi_e_0002,
    coi_e_0003,
    coi_e_0004,
    coi_e_0005,
    coi_e_0006,
    coi_e_0007
];

sprite_index = sprites_pensando[frame_atual];
audio_play_sound(relincho, 10, false);