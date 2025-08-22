// --- Lógica de Vidas e Vitória (sem alterações) ---
if (global.vidas < 0) {
    global.tela_atual = GameOver;
}

if (global.pergunta_atual >= 10) {
    global.tela_atual = Ganhou;
}


// --- Lógica das Cenouras (sem alterações) ---
if (instance_exists(Cenoura3)) {
    if (global.vidas >= 3) {
        Cenoura3.sprite_index = cenoura;
    } else {
        Cenoura3.sprite_index = cenoura_comida;
    }
}
if (instance_exists(Cenoura2)) {
    if (global.vidas >= 2) {
        Cenoura2.sprite_index = cenoura;
    } else {
        Cenoura2.sprite_index = cenoura_comida;
    }
}
if (instance_exists(Cenoura1)) {
    if (global.vidas >= 1) {
        Cenoura1.sprite_index = cenoura;
    } else {
        Cenoura1.sprite_index = cenoura_comida;
    }
}


// --- Lógica de Áudio com Fading (CORRIGIDO) ---
var _musica_a_tocar;

switch (global.tela_atual) {
    case Home: case Como:
        _musica_a_tocar = home;
        break;
    case Ganhou:
        _musica_a_tocar = ganhou;
        break;
    case GameOver:
        _musica_a_tocar = gameover;
        break;
    case Pergunta01: case Pergunta02: case Pergunta03: case Pergunta04: case Pergunta05: case Pergunta06: case Pergunta07: case Pergunta08: case Pergunta09:
        _musica_a_tocar = perguntas;
        break;
    case Pergunta10:
        _musica_a_tocar = ultima;
        break;
}

// 1. Lógica para iniciar o fading
if (_musica_a_tocar != global.musica_atual && audio_state == "playing") {
    global.musica_alvo = _musica_a_tocar;

    if (global.tela_atual == Pergunta10) {
        fade_duration = game_get_speed(gamespeed_fps) * 0.25; // 2,5 segundos
    } else {
        fade_duration = game_get_speed(gamespeed_fps) * 0.5; // 5 segundos
    }
    
    fade_timer = fade_duration;
    audio_state = "fading_out";
}

// 2. Lógica para o Fade-out (diminuir o volume)
if (audio_state == "fading_out") {
    fade_timer -= 1;
    var _gain = fade_timer / fade_duration;

    audio_sound_gain(global.musica_atual, _gain, 0);

    if (fade_timer <= 0) {
        audio_stop_sound(global.musica_atual);
        
        global.musica_atual = global.musica_alvo;
        audio_play_sound(global.musica_atual, 10, true);
        audio_sound_gain(global.musica_atual, 0, 0);
        
        fade_timer = 0;
        audio_state = "fading_in";
    }
}

// 3. Lógica para o Fade-in (aumentar o volume)
if (audio_state == "fading_in") {
    fade_timer += 1;
    var _gain = fade_timer / fade_duration;
    
    audio_sound_gain(global.musica_atual, _gain, 0);
    
    if (fade_timer >= fade_duration) {
        audio_state = "playing";
    }
}


// --- Lógica para Mudar de Tela (CORRIGIDO) ---
if (global.tela_atual != room) {
    room_goto(global.tela_atual);
}