
if (global.vidas == 2) {

  // Perdeu 1 vida

  sprites_pensando[0] = triste_0010;

  sprites_pensando[1] = pensante_triste_0005;

  sprites_pensando[2] = triste_0010;

  sprites_pensando[3] = pensante_triste_0013;

} else if (global.vidas == 1) {

  // Perdeu 2 vidas

  sprites_pensando[0] = triste_0014;

  sprites_pensando[1] = pensante_triste_0005;

  sprites_pensando[2] = triste_0014;

  sprites_pensando[3] = pensante_triste_0013;

} else if (global.vidas <= 0) {

  // Perdeu 3 vidas ou mais

  sprites_pensando[0] = triste_0020;

  sprites_pensando[1] = pensante_triste_0005;

  sprites_pensando[2] = triste_0020;

  sprites_pensando[3] = pensante_triste_0013;

} else { // global.vidas == 3

  // Com 3 vidas, a animação padrão é restaurada

  sprites_pensando[0] = paulo_pensante_0002;

  sprites_pensando[1] = paulo_pensante_0001;

  sprites_pensando[2] = paulo_pensante_0002;

  sprites_pensando[3] = paulo_pensante_0003;

}


tempo_passado += 1;



if (tempo_passado >= tempo_espera) {

  tempo_passado = 0;

  frame_atual = (frame_atual + 1) mod array_length(sprites_pensando);

  sprite_index = sprites_pensando[frame_atual];

}