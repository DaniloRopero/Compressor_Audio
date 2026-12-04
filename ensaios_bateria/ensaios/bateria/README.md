# Ensaio complementar em hospedeiro: bateria

Este ensaio repete, com um loop de bateria, a verificação da Subseção 10.9.3 da monografia (feita com guitarra) e o protocolo do [ensaio com voz](../voz/). Atende ao trabalho futuro da Seção 11.4. Usa só o que a interface exibe (telemetria, medidores e curva estática), com uma casa decimal. São, portanto, verificações de coerência: a validação quantitativa está nos Capítulos 8 e 9.

## 1. Condições de ensaio

- **Hospedeiro:** Ableton Live, loop de áudio *Reggaeton Beat 105 bpm* da biblioteca da estação de trabalho, tocado em repetição.
- **Áudio:** 44,1 kHz, bloco de 256 amostras.
- **Latência:** declarada nula nas três capturas, coerente com a arquitetura *feedforward* sem antecipação (Subseção 7.6.4).
- **Nível:** o loop é normalizado, com pico de entrada de 0,0 dBFS nas três capturas. Clipe e volume não foram alterados entre elas.
- **Parâmetros manuais:** limiar −12 dBFS, razão 4:1, joelho 6 dB, liberação 100 ms, compensação +3 dB.
- **Ensaios:**

| Ensaio | Ataque | Modos adaptativos |
|---|---|---|
| 1 | 10 ms | nenhum |
| 2 | 100 ms | nenhum |
| 3 | adaptado | os quatro |

μ, σ e o fator de crista dependem só da entrada e são estimados mesmo com os modos desligados (Seção 9.10). As diferenças entre as capturas refletem, portanto, instantes diferentes do loop.

**Tabela B1 – Valores exibidos pela interface**

| Grandeza | Ensaio 1 | Ensaio 2 | Ensaio 3 |
|---|---|---|---|
| Limiar em vigor (dB) | −12,0 | −12,0 | −9,1 |
| Razão em vigor | 4,00 : 1 | 4,00 : 1 | 4,97 : 1 |
| Ataque (ms) | 10,0 | 100,3 | 28,4 |
| Compensação (dB) | +3,0 | +3,0 | +2,7 |
| Fator de crista (dB) | 12,3 | 10,0 | 8,6 |
| Nível de curto prazo (dBFS) | −12,2 | −11,2 | −10,5 |
| Média μ / desvio σ (dB) | −18,0 / 7,5 | −17,1 / 7,9 | −19,7 / 10,9 |
| Redução de ganho (dB) | −4,6 | −1,9 | −5,4 |
| Pico de entrada / saída (dBFS) | −0,0 / −1,4 | −0,0 / +1,2 | −0,0 / −2,7 |
| Estado dos estimadores | aquecido | aquecido | aquecido |

Fonte: Elaborado pelo autor (2026).

## 2. Coerência dos medidores

Pela Equação 10.2, a saída é a entrada menos a redução mais a compensação:

$$
L_{\text{saída}} = L_{\text{entrada}} - G_R + M \qquad (\text{B.1})
$$

| Ensaio | Conta | Medido | Diferença |
|---|---|---|---|
| 1 | −0,0 − 4,6 + 3,0 = −1,6 dBFS | −1,4 dBFS | 0,2 dB |
| 2 | −0,0 − 1,9 + 3,0 = +1,1 dBFS | +1,2 dBFS | 0,1 dB |
| 3 | −0,0 − 5,4 + 2,7 = −2,7 dBFS | −2,7 dBFS | 0 |

Nos Ensaios 2 e 3 a cadeia fecha dentro do arredondamento. No Ensaio 1, a diferença de 0,2 dB vem da natureza das grandezas:

- os medidores registram o **pico** de cada bloco;
- a telemetria registra a **maior** redução do bloco;
- com ataque de 10 ms, a redução cresce **dentro** do bloco de 5,8 ms. No instante do pico de entrada, que é o início do golpe, ela ainda não chegou ao máximo, e o pico de saída fica acima do que a conta prevê.

Com a voz e com ataques lentos, a redução varia pouco dentro do bloco, e a diferença desaparece.

## 3. Ensaio 1: parâmetros manuais, ataque de 10 ms

**Figura B1 – Loop de bateria, parâmetros manuais, ataque de 10 ms**

![Ensaio 1](figuras/bateria_ensaio1_manual_ataque10ms.png)

Fonte: Elaborado pelo autor (2026). Loop de bateria da biblioteca da estação de trabalho, 44,1 kHz, bloco de 256 amostras, nenhum modo adaptativo ativo.

**Ponto de operação.** O marcador está em −12,2 dBFS, dentro do joelho (−15 a −9 dBFS), e a telemetria registra 4,6 dB de redução. Como na Subseção 10.9.3, o marcador mostra o nível de curto prazo, que é uma média. O detector que comanda o ganho é de pico, e o pico está em 0,0 dBFS.

**Redução abaixo da curva estática.** Para o pico de 0,0 dBFS:

$$
G_{\text{estática}} = (x_G - T)\left(1 - \tfrac{1}{R}\right) = (0{,}0 + 12)\times 0{,}75 = 9{,}0\ \text{dB} \qquad (\text{B.2})
$$

A interface registra 4,6 dB, pelas mesmas duas causas do ensaio com voz:

1. o envelope suavizado com τ<sub>A</sub> = 10 ms não alcança o valor estático durante o golpe;
2. o detector de valor absoluto instantâneo cruza o zero a cada semiciclo (Subseções 8.5.2 e 8.8.4).

**Assimetria ataque × liberação.** No registro temporal, a redução (laranja) desce junto com cada golpe e volta devagar, com liberação de 100 ms, formando um dente de serra na cadência do loop. É a assimetria que o Capítulo 6 verificou sob degrau, aqui sobre material real, como pede a Subseção 10.1.3.

**Leis adaptativas, se ativas (Subseções 9.2.1 e 9.3.1).**

$$
T = -18{,}0 + 1{,}0\times 7{,}5 = -10{,}5\ \text{dB} \qquad R = 2 + 0{,}5\,(12{,}3 - 3) = 6{,}65 \qquad (\text{B.3})
$$

## 4. Ensaio 2: parâmetros manuais, ataque de 100 ms

**Figura B2 – Loop de bateria, parâmetros manuais, ataque de 100 ms**

![Ensaio 2](figuras/bateria_ensaio2_manual_ataque100ms.png)

Fonte: Elaborado pelo autor (2026). Mesmas condições da Figura B1, com ataque de 100 ms.

Para o mesmo pico de 0,0 dBFS, a curva estática prevê 9,0 dB, mas a interface registra 1,9 dB. Com τ<sub>A</sub> = 100 ms, o envelope leva 100 ms para cobrir 63,2% da excursão (Subseção 3.4.3).

No registro temporal, a redução atinge o máximo **depois** de cada golpe, e não durante ele. O transiente passa quase sem compressão, e o ganho desce só na cauda do som.

Com a compensação de +3 dB, o pico de saída chega a **+1,2 dBFS**, acima do fundo de escala; a coluna de saída mostra os segmentos vermelhos. É a limitação da Seção 11.3 (+3,811 dBFS no ensaio sintético da Subseção 8.3.1), agora sobre bateria real.

**Efeito do ataque, com o mesmo clipe e o mesmo nível:**

| Ataque | Redução registrada | Pico de saída |
|---|---|---|
| 10 ms (Ensaio 1) | 4,6 dB | −1,4 dBFS |
| 100 ms (Ensaio 2) | 1,9 dB | +1,2 dBFS |

O ataque decide se o golpe é comprimido ou passa. As capturas são de instantes diferentes do loop, então a comparação é qualitativa; a dinâmica do ataque foi validada sob degrau nas Seções 6.7 e 8.7.

**Leis adaptativas, se ativas.**

$$
T = -17{,}1 + 1{,}0\times 7{,}9 = -9{,}2\ \text{dB} \qquad R = 2 + 0{,}5\,(10{,}0 - 3) = 5{,}50 \qquad (\text{B.4})
$$

## 5. Ensaio 3: quatro modos adaptativos ativos

**Figura B3 – Loop de bateria, quatro modos adaptativos ativos**

![Ensaio 3](figuras/bateria_ensaio3_quatro_modos.png)

Fonte: Elaborado pelo autor (2026). Mesmas condições da Figura B1, com os modos de limiar, razão, ataque e compensação ativos.

**Limiar (Subseção 9.2.1).**

$$
T = \mu + k\sigma = -19{,}7 + 1{,}0\times 10{,}9 = -8{,}8\ \text{dB} \qquad (\text{B.5})
$$

A tela mostra −9,1 dB. A diferença de 0,3 dB tem duas origens:

- **defasagem de um bloco**, a mesma observada na razão do ensaio com voz: o limiar em vigor foi calculado no início do bloco (Subseção 9.1.2), e a telemetria mostra μ e σ do fim. Num trecho de golpe, μ e σ mudam alguns décimos de dB por bloco;
- **arredondamento** de μ e σ a uma casa decimal.

**Razão (Equação 9.6).** Com o fator de crista exibido, de 8,6 dB, a lei daria 4,80. A razão em vigor, 4,97, corresponde a:

$$
CF = 3 + \frac{4{,}97 - 2}{0{,}5} = 8{,}9\ \text{dB} \qquad (\text{B.6})
$$

É o fator de crista do fim do bloco anterior. Aqui ele caiu 0,3 dB dentro do bloco, porque pico e RMS decaem entre golpes. No ensaio com voz, um pico novo fez o fator de crista subir.

**Ataque (Equação 9.12).** Invertendo a lei:

$$
\hat{v} = v_{ref}\left(\frac{\tau_{A,max} - \tau_{A,min}}{\tau_A - \tau_{A,min}} - 1\right) = 10\left(\frac{49{,}5}{27{,}9} - 1\right) \approx 7{,}7\ \text{dB/ms} \qquad (\text{B.7})
$$

O valor está dentro da faixa validada, de 0,1 a 10 dB/ms (Subseção 9.4.4), e é cerca de cinco vezes a derivada da voz (1,46 dB/ms). O ataque ficou mais curto: 28,4 ms, contra 43,7 ms na voz.

**Compensação.** +2,7 dB, dentro da faixa de 0 a 24 dB, e a cadeia fecha exatamente (Seção 2).

**Estado adaptativo na tela.** Os quatro valores aparecem em âmbar nos controles e na telemetria, e o campo de modos ativos indica T · R · τ<sub>A</sub> · M. A curva estática já é desenhada com o limiar e a razão adaptados: a linha do limiar fica em −9,1 dBFS, e não em −12. Isso mostra o que está sendo aplicado, e não o ajuste manual (Subseção 10.5.2).

## 6. Comparação com a voz (quatro modos ativos)

| Grandeza | Voz | Bateria |
|---|---|---|
| Derivada retida v̂ (dB/ms) | 1,46 | 7,7 |
| Ataque adaptado (ms) | 43,7 | 28,4 |
| Fator de crista nas capturas (dB) | 8,4 a 11,6 | 8,6 a 12,3 |
| Razão adaptada | 5,05 | 4,97 |
| Desvio σ nas capturas (dB) | 4,9 a 15,2 | 7,5 a 10,9 |

São capturas pontuais, não médias.

- **A diferença entre os materiais apareceu na derivada e, com ela, no ataque.** Nas capturas, o golpe de bateria subiu cerca de cinco vezes mais rápido que o ataque das sílabas.
- **Os fatores de crista se sobrepuseram.** Medido em janela de 200 ms, o estimador vê tanto as consoantes e entradas da voz quanto os golpes do loop, e a razão ficou próxima nos dois materiais.
- **O σ da bateria é estável e menor que o da voz**, porque o loop não tem pausas. Pelo mesmo motivo, a retomada após silêncio observada na voz não ocorre aqui.

## 7. Síntese

- A cadeia de ganho fecha na tela nos três ensaios. A diferença de 0,2 dB no Ensaio 1 decorre de a telemetria registrar a maior redução do bloco enquanto o ataque ainda cresce dentro dele.
- Com os quatro modos ativos, as quatro leis são coerentes com a telemetria:
  - limiar e razão correspondem ao estado do bloco anterior;
  - o ataque corresponde a uma derivada dentro da faixa validada;
  - a compensação fica na faixa admissível.
- O par de ensaios com ataque de 10 e de 100 ms mostra, sobre bateria real, que o ataque decide se o transiente passa. Com 100 ms e compensação de +3 dB, a saída ultrapassa o fundo de escala (+1,2 dBFS): é a limitação de sobressinal da Seção 11.3.
- Comparada à voz, a bateria distingue-se pela derivada do envelope (7,7 contra 1,46 dB/ms) e pelo ataque mais curto. Nas capturas, os fatores de crista dos dois materiais se sobrepuseram.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `figuras/bateria_ensaio1_manual_ataque10ms.png` | Figura B1 |
| `figuras/bateria_ensaio2_manual_ataque100ms.png` | Figura B2 |
| `figuras/bateria_ensaio3_quatro_modos.png` | Figura B3 |
