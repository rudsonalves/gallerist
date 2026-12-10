# Bot do Gallerist

Este documento registra as definições acordadas para um bot que simula a presença de outro jogador. A lista de variáveis de estado da partida é inicial e pode crescer conforme examinarmos outras ações. As regras de decisão ainda abertas estão indicadas ao final.

## Propósito

O bot cria interação com o jogador: ocupa locais e espaços, bloqueia opções e consome recursos e componentes limitados do jogo. Suas ações devem ser coerentes com as regras, mas ele não precisa controlar pontos nem disputar a vitória. Seu comportamento não deve ser completamente aleatório.

## Preferências sorteadas

O bot não recebe cartas físicas de Art Dealer ou Curator. Em vez disso, sorteia internamente:

- três posições de preferência para venda (`a0`, `a1` e `a2`);
- quatro posições de preferência para exposição.

Cada posição contém um dos quatro tipos de arte: arte moderna, escultura, pintura ou fotografia. Os sorteios podem repetir tipos. Por exemplo, as três posições de venda podem conter pintura, pintura e fotografia. As posições não estabelecem uma prioridade permanente: a ordem de consulta é sorteada quando o bot toma uma decisão.

Essas preferências são dados persistentes do bot durante a partida. Elas orientam escolhas entre ações possíveis, mas não são objetivos obrigatórios nem exigem contabilizar a pontuação. As preferências de venda guiam a obtenção de contratos e a aquisição de obras; as de exposição também orientam a aquisição e a manutenção de obras na galeria.

## Variáveis de estado da partida

Os tópicos abaixo identificam o que o bot precisa acompanhar em seu próprio estado durante uma partida. As consequências para as ações são registradas junto de cada variável para explicar por que ela é necessária. Esta lista ainda não é definitiva.

### Visitantes no hall e na galeria

O bot controla separadamente os visitantes no hall de entrada (Lobby) e na sua galeria. Em cada um desses espaços, registra a quantidade de Collectors (meeples brancos), Investors (marrons) e VIPs (rosa). As quantidades são atualizadas sempre que um visitante entra, sai ou se move entre espaços.

O estado do hall permite verificar o acesso do bot às colunas do International Market. O estado da galeria permite aplicar os efeitos das ações que dependem dos visitantes presentes, como o aumento de fama proporcionado pelos Collectors. As regras específicas de escolha e movimentação dos visitantes ainda serão definidas.

### Obras na galeria

O bot controla as obras que mantém expostas na sua galeria. A galeria comporta até três obras normalmente. A quarta posição só pode ser usada enquanto houver pelo menos uma Masterpiece exposta na galeria. Portanto, antes de comprar uma obra, o bot deve verificar se há uma posição disponível segundo essa condição.

### Assistants

O bot acompanha seus próprios meeples Assistants. Ele começa com oito Assistants na fila de desemprego, indisponíveis para as demais ações, e dois já liberados no escritório. A ação **Media Center → Hire Assistants** libera Assistants da fila ao longo da partida, respeitando as vagas disponíveis no escritório.

O bot acompanha quais de seus Assistants estão disponíveis e quais foram colocados em outros espaços. Para ocupar um espaço do International Market, seja em **Take a Reputation tile** ou **Make an offer for Art of International Renown**, precisa ter um Assistant que possa colocar ali. Um Assistant colocado no mercado fica ocupado naquele espaço e não pode ser usado novamente em outra ação.

### Assinaturas sob controle do bot

O bot acompanha apenas as assinaturas de artistas que estão sob seu controle: uma eventual assinatura reservada como comissão e as assinaturas vinculadas às obras que comprou. Ao vender uma obra, libera a assinatura correspondente.

A disponibilidade total de assinaturas junto a cada artista pertence ao estado compartilhado do jogo. O bot consulta esse estado para verificar se uma compra é possível, sem duplicar esse controle em seu estado próprio.

### Espaços e fichas de reputação

O bot controla a ocupação dos espaços de reputação de seu tabuleiro individual e a quantidade de fichas obtidas pela ação **Take a Reputation tile**. Ele não precisa avaliar os efeitos das fichas.

Uma das posições de reputação está reservada para a ficha que começa no espaço da terceira obra de arte do tabuleiro individual. Por isso, o bot pode executar **Take a Reputation tile** no máximo cinco vezes durante a partida, desde que cumpra os demais requisitos da ação e haja uma ficha acessível no mercado.

Após a quinta execução, **Take a Reputation tile** deixa de ser uma opção para o bot. No International Market, ele poderá executar apenas **Make an offer for Art of International Renown**, quando cumprir os requisitos dessa ação.

## Regras de decisão já definidas

### Primeira rodada

Na primeira rodada, o bot escolhe uma destas localizações:

- **Colónia dos Artistas:** comprar uma obra ou descobrir um artista.
- **Sales Office:** obter um contrato de venda, orientado pelas preferências de venda.

O bot não escolhe o International Market nem o Media Center nessa rodada.

#### Escolha na Colónia dos Artistas

1. Sorteia uma ordem de consulta para `a0`, `a1` e `a2`.
2. Percorre essa ordem e procura, para cada tipo de arte, um artista já descoberto do qual possa comprar uma obra. Compra a primeira obra possível conforme essa busca.
3. Se não houver compra possível em nenhuma das três posições, percorre **a mesma ordem** e procura um artista ainda não descoberto do tipo correspondente que possa descobrir. Descobre o primeiro possível.

Tipos repetidos continuam presentes nas posições sorteadas. A compra tem precedência sobre a descoberta em toda a lista: a busca por descoberta só começa depois de esgotar as possibilidades de compra.

## Pontos ainda não definidos

- Como o bot escolhe entre a Colónia dos Artistas e o Sales Office na primeira rodada.
- Como desempata artistas ou obras igualmente elegíveis dentro do mesmo tipo.
- Como as quatro posições de exposição são consultadas e como interagem com as de venda em decisões posteriores.
- Como escolhe contratos específicos, vende obras, decide a movimentação dos visitantes e atua após a primeira rodada.
- Como o bot usa e acompanha os demais recursos necessários às suas ações, sem controlar pontuação.

As regras do jogo usadas como referência estão em [The Gallerist rulebook v0.95](manuals/The_Gallerist_rulebook_v0.95.pdf).
