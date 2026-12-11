% =========================================================
% GERACAO DOS SINAIS DE ENSAIO DO CAPITULO 8
%
% Escreve os dois sinais de entrada exigidos pelos scripts de
% validacao da implementacao em C++. Ambos sao reconstruidos
% a partir da Secao 2 de bloco_base.m e das condicoes
% anotadas em constantes_de_tempo.m.
%
%   sinal_teste.wav   tres trechos de 1 s, um por regiao da
%                     curva estatica:
%                       0,10 a 440 Hz   abaixo do joelho
%                       0,80 a 440 Hz   compressao plena
%                       0,30 a 220 Hz   dentro do joelho
%
%   sinal_degrau.wav  onda quadrada de amplitude absoluta
%                     constante, com degrau de nivel:
%                       0,00 a 0,10 s   0,10   abaixo do limiar
%                       0,10 a 0,40 s   0,80   compressao plena
%                       0,40 a 1,00 s   0,10   liberacao
%                     A tensao de controle e um degrau
%                     verdadeiro, condicao necessaria para
%                     recuperar tau_A e tau_R.
%
% Requerido por: validacao_cruzada.m, acomodacao.m,
%                metricas_dinamica.m, constantes_de_tempo.m
%
% Gera: sinal_teste.wav, sinal_degrau.wav  (mono, 32 bits float)
% =========================================================
clear; clc;

fs = 44100;

% ---------------------------------------------------------
%  1 — SINAL DE TESTE PADRAO  (tres trechos de 1 s)
% ---------------------------------------------------------
dur = 3.0;
N   = round(dur * fs);
t   = (0:N-1) / fs;

n1 = round(N / 3);
n2 = round(2 * N / 3);

x = zeros(1, N);
x(1    : n1) = 0.10 * sin(2*pi * 440 * t(1    : n1));
x(n1+1 : n2) = 0.80 * sin(2*pi * 440 * t(n1+1 : n2));
x(n2+1 : N)  = 0.30 * sin(2*pi * 220 * t(n2+1 : N));

audiowrite('sinal_teste.wav', x(:), fs, 'BitsPerSample', 32);

% ---------------------------------------------------------
%  2 — SINAL EM DEGRAU  (onda quadrada, amplitude constante)
% ---------------------------------------------------------
F_QUAD  = 100;        % Hz, mesma convencao de gerar_sinais_curva.m
DUR_D   = 1.00;       % s, total
T_SOBE  = 0.10;       % s, inicio do ataque
T_DESCE = 0.40;       % s, inicio da liberacao
A_BAIXO = 0.10;       % abaixo do limiar de -12 dBFS
A_ALTO  = 0.80;       % compressao plena

Nd = round(DUR_D * fs);
td = (0:Nd-1) / fs;

env = A_BAIXO * ones(1, Nd);
env(td >= T_SOBE & td < T_DESCE) = A_ALTO;

d = env .* sign(sin(2*pi * F_QUAD * td));

audiowrite('sinal_degrau.wav', d(:), fs, 'BitsPerSample', 32);

% ---------------------------------------------------------
%  3 — RESUMO
% ---------------------------------------------------------
fprintf('sinal_teste.wav .... %d amostras, %.1f s a %d Hz\n', N, dur, fs);
fprintf('   trecho 1 ......... 0,10 a 440 Hz   (%.2f dBFS de pico)\n', 20*log10(0.10));
fprintf('   trecho 2 ......... 0,80 a 440 Hz   (%.2f dBFS de pico)\n', 20*log10(0.80));
fprintf('   trecho 3 ......... 0,30 a 220 Hz   (%.2f dBFS de pico)\n', 20*log10(0.30));
fprintf('\nsinal_degrau.wav ... %d amostras, %.2f s a %d Hz\n', Nd, DUR_D, fs);
fprintf('   quadrada de ...... %d Hz\n', F_QUAD);
fprintf('   degrau em ........ %.2f s  (%.2f -> %.2f)\n', T_SOBE, A_BAIXO, A_ALTO);
fprintf('   retorno em ....... %.2f s  (%.2f -> %.2f)\n', T_DESCE, A_ALTO, A_BAIXO);

fprintf('\nProximos passos:\n');
fprintf('  > CompressorOffline sinal_teste.wav  saida.wav\n');
fprintf('  > CompressorOffline sinal_degrau.wav degrau.wav\n');
fprintf('  >> validacao_cruzada\n');
fprintf('  >> acomodacao\n');
fprintf('  >> metricas_dinamica\n');
fprintf('  >> constantes_de_tempo\n');
