# Ensaio complementar em hospedeiro: material vocal

Este ensaio repete, com voz, a verificação da Subseção 10.9.3 da monografia, feita com guitarra, e atende ao trabalho futuro da Seção 11.4. Usa só o que a interface exibe (telemetria, medidores e curva estática), com uma casa decimal. São, portanto, verificações de coerência: a validação quantitativa está nos Capítulos 8 e 9.

## 1. Condições de ensaio

- **Hospedeiro:** Ableton Live, faixa vocal *3-Vocal Patience Main and Harmonies* (voz principal e harmonias) da biblioteca da estação de trabalho.
- **Áudio:** 44,1 kHz, bloco de 256 amostras.
- **Latência:** declarada nula nas três capturas, coerente com a arquitetura *feedforward* sem antecipação (Subseção 7.6.4).
- **Parâmetros manuais:** limiar −12 dBFS, razão 4:1, joelho 6 dB, liberação 100 ms, compensação +3 dB.
- **Ensaios:**

| Ensaio | Ataque | Modos adaptativos |
|---|---|---|
| 1 | 10 ms | nenhum |
| 2 | 100 ms | nenhum |
| 3 | adaptado | os quatro |

Os estimadores operam mesmo com os modos desligados (Seção 9.10), de modo que μ, σ e o fator de crista são válidos nos três ensaios.

**Tabela V1 – Valores exibidos pela interface**

| Grandeza | Ensaio 1 | Ensaio 2 | Ensaio 3 |
|---|---|---|---|
| Limiar em vigor (dB) | −12,0 | −12,0 | −11,3 |
| Razão em vigor | 4,00 : 1 | 4,00 : 1 | 5,05 : 1 |
| Ataque (ms) | 10,0 | 100,3 | 43,7 |
| Compensação (dB) | +3,0 | +3,0 | +1,4 |
| Fator de crista (dB) | 8,4 | 11,6 | 10,2 |
| Nível de curto prazo (dBFS) | −15,4 | −15,3 | −15,2 |
| Média μ / desvio σ (dB) | −27,1 / 15,2 | −17,9 / 12,0 | −16,2 / 4,9 |
| Redução de ganho (dB) | −2,8 | −0,4 | −0,2 |
| Pico de entrada / saída (dBFS) | −6,8 / −6,6 | −4,2 / −1,6 | −5,4 / −4,2 |
| Estado dos estimadores | aquecido | aquecido | aquecido |

Fonte: Elaborado pelo autor (2026).

## 2. Coerência dos medidores

Em todas as capturas, a saída deve ser a entrada menos a redução mais a compensação, como na Equação 10.2:

$$
L_{\text{saída}} = L_{\text{entrada}} - G_R + M \qquad (\text{V.1})
$$

| Ensaio | Conta | Medido |
|---|---|---|
| 1 | −6,8 − 2,8 + 3,0 = −6,6 dBFS | −6,6 dBFS |
| 2 | −4,2 − 0,4 + 3,0 = −1,6 dBFS | −1,6 dBFS |
| 3 | −5,4 − 0,2 + 1,4 = −4,2 dBFS | −4,2 dBFS |

A cadeia fecha na própria tela nos três ensaios, sem diferença na casa decimal exibida.

## 3. Ensaio 1: parâmetros manuais, ataque de 10 ms

**Figura V1 – Material vocal, parâmetros manuais, ataque de 10 ms**

![Ensaio 1](figuras/voz_ensaio1_manual_ataque10ms.png)

Fonte: Elaborado pelo autor (2026). Faixa vocal da biblioteca da estação de trabalho, 44,1 kHz, bloco de 256 amostras, nenhum modo adaptativo ativo.

**Ponto de operação.** O marcador está em −15,4 dBFS, logo abaixo do início do joelho (−15 dBFS), mas a telemetria registra 2,8 dB de redução. Como na Subseção 10.9.3, o marcador mostra o nível de curto prazo, que é uma média. O detector que comanda o ganho é de pico, e o pico está em −6,8 dBFS, acima do limiar.

**Redução abaixo da curva estática.** Para o pico de −6,8 dBFS, a característica estática prevê:

$$
G_{\text{estática}} = (x_G - T)\left(1 - \tfrac{1}{R}\right) = (-6{,}8 + 12)\times 0{,}75 = 3{,}9\ \text{dB} \qquad (\text{V.2})
$$

A interface registra 2,8 dB, por duas causas:

1. o envelope, suavizado com τ<sub>A</sub> = 10 ms, não atinge o valor estático durante um pico curto;
2. o detector de valor absoluto instantâneo cruza o zero a cada semiciclo, mecanismo quantificado sob senoide nas Subseções 8.5.2 e 8.8.4 (−6,54 dB medidos contra −7,5 dB previstos).

**Leis adaptativas, se ativas (Subseções 9.2.1 e 9.3.1).**

$$
T = -27{,}1 + 1{,}0\times 15{,}2 = -11{,}9\ \text{dB} \qquad R = 2 + 0{,}5\,(8{,}4 - 3) = 4{,}70 \qquad (\text{V.3})
$$

O desvio de 15,2 dB é quase o dobro do registrado com guitarra (8,7 dB). A diferença vem das pausas entre as frases, os vales do registro temporal, que baixam a média e alargam a distribuição. O limiar resultante fica cerca de 3 dB acima do nível cantado, e só o topo das frases seria comprimido, como pretende a Subseção 9.2.1.

## 4. Ensaio 2: parâmetros manuais, ataque de 100 ms

**Figura V2 – Material vocal, parâmetros manuais, ataque de 100 ms**

![Ensaio 2](figuras/voz_ensaio2_manual_ataque100ms.png)

Fonte: Elaborado pelo autor (2026). Mesmas condições da Figura V1, com ataque de 100 ms.

Para o pico de −4,2 dBFS, a curva estática prevê (−4,2 + 12) × 0,75 = 5,9 dB de redução; a interface registra 0,4 dB. Com τ<sub>A</sub> = 100 ms, o envelope leva 100 ms para cobrir 63,2% da excursão (Subseção 3.4.3), mais que a duração dos transientes das sílabas. O compressor praticamente não atua sobre os picos.

Com a compensação de +3 dB, o pico de saída chega a −1,6 dBFS, e a coluna de saída entra na faixa vermelha (acima de −3 dBFS). É, sobre material real, a limitação da Seção 11.3: sem antecipação, o transiente passa antes que o envelope de ganho se estabeleça, e o efeito se agrava com ataques mais lentos.

As capturas não são do mesmo instante do material, então a comparação com o Ensaio 1 é qualitativa. A dinâmica do ataque foi validada sob degrau nas Seções 6.7 e 8.7.

## 5. Ensaio 3: quatro modos adaptativos ativos

**Figura V3 – Material vocal, quatro modos adaptativos ativos**

![Ensaio 3](figuras/voz_ensaio3_quatro_modos.png)

Fonte: Elaborado pelo autor (2026). Mesmas condições da Figura V1, com os modos de limiar, razão, ataque e compensação ativos.

Na Subseção 10.9.3 só os modos de limiar e de compensação estavam ativos; aqui as quatro leis operam juntas.

**Limiar (Subseção 9.2.1).**

$$
T = \mu + k\sigma = -16{,}2 + 1{,}0\times 4{,}9 = -11{,}3\ \text{dB} \qquad (\text{V.4})
$$

O valor coincide com o exibido.

**Razão (Equação 9.6).** Com o fator de crista exibido, de 10,2 dB, a lei daria 5,60. A razão em vigor, 5,05, corresponde a:

$$
CF = 3 + \frac{5{,}05 - 2}{0{,}5} = 9{,}1\ \text{dB} \qquad (\text{V.5})
$$

A diferença é do instante de observação, não da lei:

- as leis são avaliadas no **início** do bloco (`updateCore`), com o estado dos estimadores ao fim do bloco anterior (Subseção 9.1.2);
- a telemetria é publicada no **fim** do bloco;
- o estimador de pico tem ataque instantâneo (Equação 9.7), de modo que um pico novo eleva o fator de crista dentro do próprio bloco;
- o salto de 1,1 dB corresponde ao pico visível na borda direita do registro temporal.

**Ataque (Equação 9.12).** A telemetria não exibe a derivada retida, então verifica-se a plausibilidade do valor. Invertendo a lei:

$$
\hat{v} = v_{ref}\left(\frac{\tau_{A,max} - \tau_{A,min}}{\tau_A - \tau_{A,min}} - 1\right) = 10\left(\frac{49{,}5}{43{,}2} - 1\right) \approx 1{,}46\ \text{dB/ms} \qquad (\text{V.6})
$$

O resultado está dentro da faixa validada, de 0,1 a 10 dB/ms (Subseção 9.4.4).

**Compensação.** +1,4 dB, dentro da faixa de 0 a 24 dB. É menor que o ajuste manual de +3 dB porque a redução média neste trecho é pequena.

**Estado adaptativo na tela.** Os quatro valores aparecem em âmbar nos controles e na telemetria, e o campo de modos ativos indica T · R · τ<sub>A</sub> · M. Joelho e liberação, sem lei de adaptação, permanecem em ciano e sem chave (Subseção 10.7.1).

## 6. Observação: retomada do sinal após silêncio

**O que se observa.** Na Figura V3, a voz volta após cerca de 1,1 s de silêncio e 0,7 s de trecho de baixo nível. A redução de ganho mergulha a cerca de 17 dB uns 80 ms após o início da frase e volta a menos de 1 dB em cerca de 0,4 s. São leituras aproximadas do registro temporal, na escala de 3,25 px/dB.

**Causa.** O piso de análise de −100 dB (Subseção 9.2.2) é implementado como **saturação**, não como portão: o nível abaixo dele é substituído por −100 dB e entra em μ e m₂. Na retomada, a lei do limiar parte de uma estatística de pausa, o limiar fica baixo e o início da frase é comprimido em excesso. As outras leis empurram na mesma direção:

- **razão:** o pico responde instantaneamente e o RMS lentamente, então o fator de crista dispara e a razão vai a 8:1;
- **ataque:** a derivada do envelope é alta, então o ataque é curto.

**Confirmação quantitativa.** O Ensaio 2 foi capturado cerca de 1,5 s após uma retomada a partir de silêncio digital, com os estimadores operando. Para um degrau do nível de L₀ para L₁, μ e m₂ seguem a mesma fração w, e a identidade da variância dá:

$$
\mu(t) = L_0 + \Delta w, \qquad \sigma(t) = \Delta\sqrt{w(1-w)}, \qquad w = 1 - e^{-t/\tau_E},\quad \Delta = L_1 - L_0 \qquad (\text{V.7})
$$

Com L₀ = −100 dB, L₁ = −15 dB, τ<sub>E</sub> = 400 ms e t = 1,5 s:

| | Previsto (V.7) | Registrado |
|---|---|---|
| μ (dB) | −17,0 | −17,9 |
| σ (dB) | 12,9 | 12,0 |

A concordância, dentro de 1 dB, confirma que o silêncio entrou na estatística valendo −100 dB.

Aplicando a Equação 9.1, com saturação em [−50, −3] dBFS, ao mesmo modelo, obtém-se a trajetória do limiar:

**Tabela V2 – Limiar previsto após retomada a partir de silêncio digital (L₁ = −15 dB)**

| t (s) | 0,1 | 0,2 | 0,3 | 0,4 | 0,6 a 1,0 | 1,5 | 2,0 | 2,5 | 3,0 |
|---|---|---|---|---|---|---|---|---|---|
| T (dBFS) | −45,9 | −25,0 | −12,7 | −5,3 | −3,0 | −4,1 | −8,6 | −11,4 | −13,0 |

Fonte: Elaborado pelo autor (2026).

A trajetória tem três fases:

1. **até cerca de 0,3 s:** o limiar fica abaixo da voz e o início da frase é comprimido em excesso, coerente com o mergulho da Figura V3;
2. **de 0,4 a 1,8 s:** fica acima de −9 dBFS e quase não comprime;
3. **perto de 2,5 s:** acomoda-se.

É o fenômeno de memória da Subseção 9.2.4 (o desvio padrão retém o degrau), ampliado por um salto de cerca de 85 dB. O modelo supõe silêncio digital e nível constante depois; na Figura V3 a pausa terminava em trecho de baixo nível, e a comparação é qualitativa.

**Relação com a monografia.** A Subseção 9.2.2 afirma que o piso "impede que intervalos de silêncio distorçam as estimativas" e o compara ao portão absoluto da ITU-R BS.1770. A afirmação é forte demais:

- **na recomendação**, o portão exclui da média os blocos abaixo dele;
- **na implementação**, o piso satura e os inclui.

O piso limita o efeito, porque o silêncio entra valendo −100 dB e não −180 dB, mas não o elimina. A estabilidade não é afetada: as grandezas permanecem limitadas e convergem (Subseção 9.8.1).

## 7. Síntese

- A cadeia de ganho fecha na tela nos três ensaios, sem diferença na casa decimal exibida.
- Com os quatro modos ativos sobre voz:
  - o limiar reproduz a lei exatamente;
  - a razão corresponde à lei aplicada ao fator de crista do bloco anterior;
  - o ataque corresponde a uma derivada dentro da faixa validada;
  - a compensação fica na faixa admissível.
- O ataque de 100 ms mostra, sobre material real, a limitação de sobressinal da Seção 11.3.
- O ensaio revela um comportamento não registrado na monografia: a retomada após silêncio, causada pelo piso implementado como saturação e confirmada quantitativamente.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `figuras/voz_ensaio1_manual_ataque10ms.png` | Figura V1 |
| `figuras/voz_ensaio2_manual_ataque100ms.png` | Figura V2 |
| `figuras/voz_ensaio3_quatro_modos.png` | Figura V3 |

## Referência

INTERNATIONAL TELECOMMUNICATION UNION. **Recommendation ITU-R BS.1770-5**: algorithms to measure audio programme loudness and true-peak audio level. Geneva: ITU, 2023.
