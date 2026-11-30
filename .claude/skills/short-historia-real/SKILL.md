---
name: short-historia-real
description: Cria short animado em pe (9:16) de uma historia real. Acha e confere os fatos, escreve roteiro com gancho e virada, decupa os planos com camera e anima em Three.js com export MP4.
---

# Short animado de historia real

Transforma um pedido curto, tipo "o homem que mandou gelo pra um lugar onde nunca neva", num short animado em pe (1080x1920, 30 fps) de 45 a 70 segundos: historia real com os fatos conferidos, roteiro com gancho e virada, personagens que andam, falam e atuam, camera que se mexe em todo plano, legenda palavra por palavra e o MP4 exportado no navegador.

Siga as 6 etapas na ordem e nunca pule a Etapa 1, porque short de historia real com fato errado e pior que short nenhum.

## O que voce entrega

Uma pasta `short-SLUG/` (SLUG = 2 a 4 palavras do tema, sem acento) com:

| Arquivo | O que tem |
|---|---|
| `fatos.md` | cada fato com 2 fontes e o status |
| `roteiro.md` | a narracao, 1 frase por plano, com o numero do fato que ela usa |
| `planos.md` | a biblia visual e a decupagem de cada plano |
| `short.html` | a animacao, feita a partir do `molde.html` desta skill, com o botao que exporta o MP4 |
| `frases.txt` | a narracao sem asteriscos, 1 frase por linha |
| `narracao/01.wav ...` | so no Claude Code no Mac: a narracao gerada, 1 arquivo por plano |

No fim, diga ao usuario em ate 6 linhas: a historia, quantos fatos ficaram confirmados e quantos ficaram fora, a duracao estimada e como abrir e exportar.

## Etapa 1: achar a historia real e conferir os fatos

1. Se o pedido descreve a historia sem nome ("o cara que..."), descubra quem e com a busca na web. Se nao houver busca disponivel, peca ao usuario 2 links sobre a historia e pare ate ele mandar.
2. Uma boa historia pra short tem 1 protagonista, 1 aposta que parecia absurda, 1 fracasso concreto, 1 virada (truque, descoberta ou decisao) e 1 final com numero, ano ou lugar. Se faltar a virada, avise e sugira outra historia parecida.
3. Abra as fontes, nao confie no resumo da busca. Valem: enciclopedia com referencias, museu, universidade, arquivo de jornal, livro de historiador e veiculo grande. Nao valem: site de curiosidades sem fonte, forum, video de rede social e texto gerado por IA.
4. Escreva o `fatos.md` como tabela `No | Fato | Fonte 1 | Fonte 2 | Status`, com a URL de cada fonte. Status:
   - CONFIRMADO: 2 fontes independentes dizem o mesmo.
   - FONTE UNICA: so uma fonte. Fica fora do roteiro ou entra atribuido ("segundo a BBC").
   - DIVERGE: as fontes discordam no numero, na data ou em quem fez. Fica fora, ou entra so a parte em que elas concordam.
   - LENDA: frase ou episodio famoso sem registro numa fonte seria. Fica fora.
5. Numero, data, nome, lugar e citacao so entram no roteiro quando estao CONFIRMADOS. Citacao de documento (jornal, carta) traduzida e marcada como traducao no `fatos.md`.
6. Fala inventada de personagem so dramatiza o que esta confirmado, nunca traz fato novo, e vai marcada DRAMATIZACAO no `fatos.md`.
7. Mostre o resumo ao usuario (confirmados, fora e por que) e siga, a nao ser que ele tenha pedido pra aprovar antes.

## Etapa 2: o roteiro com gancho e virada

Seis batidas, nesta ordem:

1. Gancho (plano 1, ate 3 s): o fato mais absurdo e verdadeiro, com ano ou numero. Nunca comeca com "voce sabia", saudacao ou pergunta generica.
2. Quem: o protagonista e a aposta.
3. O mundo reagindo: deboche, risco, quem duvidou.
4. O fracasso: o que deu errado, concreto.
5. A virada: o truque, a descoberta ou a decisao que mudou o jogo. E o coracao do short e ocupa 2 ou 3 planos.
6. O desfecho com numero ou lugar, e um fecho de 1 frase que volta ao gancho.

Regras:
- 130 a 160 palavras, que dao uns 60 segundos. Uma frase por plano, de 8 a 18 palavras, 9 a 13 planos.
- Portugues falado, com frases que respiram com virgula e conectores (e, mas, ai, que), numero em digito e zero travessao.
- Marque com *asteriscos* uma palavra-chave por frase: ela vira a legenda em amarelo.
- Se o publico e brasileiro e existe uma ponte confirmada com o Brasil, ponha ela perto do fim.

## Etapa 3: a biblia visual

Escreva no topo do `planos.md`:
- Estilo: 3D de desenho animado, low poly, cabeca grande, olhos de ponto e cores chapadas com sombra em 3 tons, que e o que o molde faz.
- Personagens (ate 4 por cena): nome, papel, cor do casaco em hex, chapeu (`cartola`, `coco`, `bone`, `palha` ou `nenhum`), tom de pele em hex e 1 gesto que e a cara dele (o protagonista aponta pra frente, o rival ri).
- Cenarios (3 a 7): cada um com 3 a 6 objetos que contam a historia (navio, blocos de gelo, palmeira, jornal, grade de prisao). Reaproveite o mesmo cenario em mais de um plano, com camera diferente.
- Paleta: 6 a 10 cores em hex, com 1 cor de destaque que volta na virada.

## Etapa 4: a decupagem

No `planos.md`, uma linha por plano: `No | narracao | cenario | quem faz o que e quando (em fracao do plano) | camera (movimento, de onde pra onde) | texto na tela`.

O que separa o short caprichado do short parado:
- **Camera sempre em movimento.** Nenhum plano com a camera parada. Varie entre aproximar (dolly in), afastar revelando, travelling lateral acompanhando quem anda, orbita em volta do personagem, grua descendo do alto, plongee (de cima), contra-plongee (de baixo, pra quem tem poder ou ri do outro) e chicote (movimento rapido no fim).
- **Todo plano tem alguem agindo** ou um objeto mudando (gelo derretendo, navio balancando, jornal chegando perto).
- Quem a narracao cita aparece no plano, falando ou reagindo.
- Alterne aberto (onde estamos) e fechado (emocao), e nunca ponha 3 planos abertos seguidos.
- O plano 1 ja comeca em movimento e com o titulo na tela.
- A virada muda o visual: cenario novo, luz ou a cor de destaque.
- Texto na tela so no plano 1 e onde houver numero que importa, com ate 5 palavras.
- O quadro em pe e estreito: deixe quem importa perto do centro horizontal, a ate 2 unidades do eixo da camera, e use lente de 45 a 55 (o padrao e 50).

## Etapa 5: animar no short.html

1. Copie o `molde.html` desta skill para `short-SLUG/short.html`. Nunca escreva o motor do zero, porque ele ja tem o boneco com articulacoes, as acoes, a camera, a legenda sincronizada e o export.
2. Edite so os 3 blocos marcados no topo do script:
   - `NOME_ARQUIVO` e `COR`;
   - `CENAS`: uma funcao por cenario, montada com as pecas prontas (`caixa`, `cilindro`, `cone`, `esfera`, `chao`, `mar`, `sol`, `pinheiro`, `palmeira`, `navio`, `flocos`, `jornal`, `boneco`). Cada funcao devolve `{grupo, ceu, bonecos:{nome: boneco}, animar(u, t)}`. Use `animar` pro objeto que muda dentro do plano (u vai de 0 a 1 no plano, t e o tempo total em segundos);
   - `PLANOS`: 1 por frase do roteiro, com `cena`, `narr`, `cam`, `acoes` e `texto` opcional.
3. Acoes do boneco: `andar {de, para}`, `virar {ang}`, `falar`, `apontar {braco:'E'|'D'}`, `acenar`, `comemorar`, `rir`, `susto`, `triste`, `negar`, `carregar`, `olhar {alvo}` e `pular {vezes}`. O tempo de toda acao e `t: [inicio, fim]` em fracao do plano, e por isso o plano continua sincronizado quando a narracao muda de tamanho.
4. Camera: `{de, para, alvoDe, alvoPara, lente, mov}` com `mov` igual a `suave` (padrao), `linear` ou `chicote`, ou entao `{orbita: {centro, raio, altura, de, para}, alvo}` com os angulos em graus.
5. Coordenadas: chao em y = 0, a camera olha de +z pra -z, o boneco mede uns 3 de altura e a cabeca fica em y = 2,35. Objeto parado fica na cena, e personagem que muda de lugar usa `andar`.
6. Limites: ate 7 cenarios e 4 bonecos por cena. Nada de modelo externo (.glb), imagem ou textura baixada: tudo e geometria do Three.js e texto desenhado em canvas (veja a funcao `jornal`). Pessoa real vira boneco, nunca foto.
7. Peca que se repete (predio, grade de prisao, carroca) vira uma funcao como `navio()` e e reaproveitada.

## Etapa 6: narracao e MP4

- A narracao e 1 arquivo por plano, com os nomes 01, 02, 03... na ordem dos planos. Escreva o `frases.txt` com 1 frase por linha, sem os asteriscos.
- No Claude Code num Mac, gere a narracao com a voz Luciana, que ja vem no macOS:
  ```bash
  cd short-SLUG && mkdir -p narracao && i=1
  while IFS= read -r linha || [ -n "$linha" ]; do
    say -v Luciana -r 185 -o "narracao/$(printf %02d $i).wav" --data-format=LEI16@24000 "$linha"; i=$((i+1))
  done < frases.txt
  ```
- Sem Mac ou sem terminal, diga ao usuario pra gravar a propria voz no celular, uma frase por arquivo, com os mesmos nomes.
- O usuario abre o `short.html` no Chrome ou no Edge no computador. No Claude Code, abra voce mesmo com `open short-SLUG/short.html` no Mac ou `start short-SLUG/short.html` no Windows. Nao prometa export no Safari nem no celular.
- No painel: Narracao (seleciona todos os arquivos de uma vez), Trilha (opcional, entra a 15% e some no fim), Tocar e Exportar MP4 9:16. O motor estica cada plano pro tamanho da fala e distribui a legenda dentro dela.
- O export sai em 1080x1920, 30 fps, video H.264 e audio AAC quando o navegador codifica, com o nome `NOME_ARQUIVO.mp4`.

## Conferencia antes de entregar

Abra o `short.html` e pare em 1 momento de cada plano com a barra de tempo (da pra abrir direto num tempo com `short.html?t=12.5`). Em todos:
- quem a narracao cita esta no quadro, com o rosto visivel;
- a camera se mexe e nada atravessa o chao ou a parede;
- a legenda nao cobre nem rosto nem numero da tela;
- o titulo do plano 1 aparece ja no primeiro quadro.

E no `fatos.md`: toda frase do roteiro aponta pra um fato CONFIRMADO ou uma DRAMATIZACAO marcada.

## Erros comuns

- Personagem fora do quadro: o formato em pe corta os lados. Aproxime o personagem do centro ou afaste a camera.
- Legenda fora de tempo: a narracao foi gravada num arquivo so. Divida em 1 arquivo por plano.
- Export sem audio ou com erro: o arquivo foi aberto no Safari ou num navegador antigo. Use o Chrome atualizado.
- Plano parado: a camera tem `de` igual a `para`, ou o plano nao tem nenhuma acao.
- Fato de uma fonte so virando afirmacao: volte ao `fatos.md`.

## Exemplo resumido

Pedido: "o homem que mandou gelo pra um lugar onde nunca neva".
- Historia: Frederic Tudor, Boston, 1806.
- Confirmados em 2 fontes: o navio com gelo pra Martinica em 1806, o deboche do jornal Boston Gazette, o prejuizo da primeira viagem, a prisao por divida 2 vezes, a serragem como isolante, os depositos nos portos quentes, a chegada a India em 1833 com umas 100 toneladas, a chegada ao Rio de Janeiro em 1834 e o apelido Rei do Gelo.
- Ficaram fora: o peso da carga de 1806 (a BBC diz 80 toneladas e o Boston Globe, 130) e "ninguem na ilha sabia o que fazer com gelo" (a BBC diz isso, a Wikipedia diz que ele vendeu boa parte do que sobrou).
- Os 5 primeiros planos dessa historia ja estao no `molde.html`: abra pra ver o padrao de cena, camera e acao antes de escrever os seus.
