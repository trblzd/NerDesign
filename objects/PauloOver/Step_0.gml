if (frame_atual < array_length(sprites_pensando)) {
    tempo_passado += 1;

    if (tempo_passado >= tempo_espera) {
        // Zera o tempo para o próximo ciclo
        tempo_passado = 0;
        
        // Avança para o próximo frame
        frame_atual++;

        // Checa se ainda existem frames para exibir
        if (frame_atual < array_length(sprites_pensando)) {
            sprite_index = sprites_pensando[frame_atual];
            tempo_espera += 0.005 * room_speed;
        }
    }
}
if (frame_atual >= array_length(sprites_pensando) - 1) {
    // Verifica se os botões ainda não foram mostrados para evitar que
    // o código rode a cada passo
    if (!instance_exists(sairh) || sairh.visible == false) {
        
        // Ativa a visibilidade do botão 'sairh' se ele existir
        with (sairh) {
            visible = true;
        }

        // Ativa a visibilidade do botão 'tentarnovamente' se ele existir
        with (TentarNovamente) {
            visible = true;
        }
    }
}