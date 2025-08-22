global.vidas--;
audio_play_sound(errou, 5, false);
global.pergunta_atual++;
global.tela_atual = global.telas_jogo[global.pergunta_atual + 1];