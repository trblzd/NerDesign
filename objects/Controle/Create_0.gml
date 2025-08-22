persistent = true;
global.telas_jogo = [Home, Pergunta01, Pergunta02, Pergunta03, Pergunta04, Pergunta05, Pergunta06, Pergunta07, Pergunta08, Pergunta09, Pergunta10, Ganhou, GameOver, Como];

global.vidas = 3;
global.pergunta_atual = 0;
global.tela_atual = Home;

global.musica_atual = home; 
global.musica_alvo = noone; 
audio_state = "playing";
fade_timer = 0;
fade_duration = 0;

audio_play_sound(global.musica_atual, 10, true);
audio_sound_gain(global.musica_atual, 1, 0);