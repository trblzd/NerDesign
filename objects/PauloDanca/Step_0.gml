tempo_passado += 1;

if (tempo_passado >= tempo_espera) {
    tempo_passado = 0;
    
    frame_atual = (frame_atual + 1) mod array_length(sprites_pensando);
    sprite_index = sprites_pensando[frame_atual];

     tempo_espera = (0.1 + random(0.3)) * room_speed;
}