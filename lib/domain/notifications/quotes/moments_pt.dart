/// Quote openings for a part of the month or a season, and advice that only
/// fits some moments, in Portuguese.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<MonthPart, List<String>> monthsPt = {
  MonthPart.start: [
    'Mês novo, versão nova de você.',
    'O mês começou: escreva uma história que dê orgulho.',
    'Um mês inteiro na sua frente. Não peça licença.',
    'Este é o mês em que você para de adiar.',
    'O placar zerou. Vá buscar a vitória.',
    'Começo de mês é promessa. Cumpra a sua.',
  ],
  MonthPart.middle: [
    'Metade do mês passou. A virada é agora.',
    'Meio do mês: quem tem coragem dobra a aposta.',
    'Ainda há meio mês para surpreender todo mundo.',
    'O meio do mês testa. Passe no teste.',
    'É no meio do caminho que nascem os gigantes.',
    'Metade já foi. Faça a outra metade valer por duas.',
  ],
  MonthPart.end: [
    'O mês acaba, a sua força não.',
    'Últimos dias do mês: dê o golpe final.',
    'Termine este mês de cabeça erguida.',
    'Fim de mês é onde o esforço vira resultado.',
    'Os últimos passos são os que definem o campeão.',
    'O mês fecha a porta. Saia por ela de cabeça erguida.',
  ],
  MonthPart.between: [
    'Nenhum dia do mês é pequeno para quem sonha grande.',
    'Um dia comum é onde se constrói o extraordinário.',
    'Hoje pode ser o dia mais importante deste mês.',
    'O mês está correndo. Corra mais que ele.',
    'Este dia não volta. Deixe a sua marca nele.',
    'Cada dia do mês é um tijolo do seu império.',
  ],
};

const Map<Season, List<String>> seasonsPt = {
  Season.spring: [
    'É primavera: chegou a sua hora de florescer.',
    'A primavera prova que nenhum inverno vence.',
    'Na primavera, tudo o que resistiu floresce. Você também.',
    'Nenhuma flor pede permissão para abrir.',
    'Primavera: o que você enterrou era semente.',
    'Como a primavera, volte mais forte.',
    'Toda primavera foi, antes, uma longa espera.',
  ],
  Season.summer: [
    'É verão: brilhe sem pedir desculpa.',
    'O verão arde, e a sua vontade também.',
    'Neste verão, seja fogo, não fumaça.',
    'O sol não compete com ninguém. Só brilha.',
    'Verão é energia. Use a sua até a última gota.',
    'É verão, e o calor maior vem de dentro.',
    'Neste verão, não fique na sombra de ninguém.',
  ],
  Season.autumn: [
    'É outono: deixe cair o que não te deixa subir.',
    'O outono mostra que perder folhas não mata a árvore.',
    'Outono é tempo de colher o que a coragem plantou.',
    'Como a árvore no outono, solte tudo, menos a raiz.',
    'No outono, só cai o que já não serve.',
    'É outono: mude sem medo.',
    'Neste outono, troque de pele e siga em frente.',
  ],
  Season.winter: [
    'É inverno, e o fogo é você.',
    'O inverno não derruba quem tem raiz.',
    'Os fortes são feitos no inverno.',
    'Neste inverno, construa em silêncio e vença em voz alta.',
    'Nenhum inverno dura para sempre. A sua força, sim.',
    'É inverno: enquanto tudo congela, avance.',
    'O frio testa. A sua vontade responde.',
  ],
};

const Map<QuoteTheme, List<String>> themedPt = {
  QuoteTheme.morning: [
    'Vença a primeira hora e o dia será seu.',
    'Enfrente o mais difícil primeiro. O resto vai ter medo de você.',
    'Comece agora. A coragem vem no caminho.',
    'Levante-se com uma missão, não com uma lista de queixas.',
    'Primeiro o dever, depois o mundo.',
    'Dê ao dia o melhor de você antes que ele peça.',
    'Saia da cama como quem tem um império a construir.',
    'O primeiro passo da manhã já derrota mil dúvidas.',
  ],
  QuoteTheme.afternoon: [
    'Mais uma. Só mais uma. É assim que se vence.',
    'Termine o que os outros largariam.',
    'O segundo fôlego existe. Vá buscá-lo.',
    'Não entregue o dia. Ele ainda pode ser seu.',
    'Quem termina cansado termina orgulhoso.',
    'Agora é a hora em que os campeões se revelam.',
    'Dez minutos de garra ainda viram o jogo.',
    'Não pare quando cansar. Pare quando terminar.',
  ],
  QuoteTheme.evening: [
    'Descanse como quem luta. Amanhã a vitória é sua.',
    'Perdoe o que não deu certo e volte mais forte.',
    'Descansar não é desistir. É recarregar para vencer.',
    'Decida agora quem você vai ser amanhã.',
    'Feche os olhos sabendo que você não desistiu.',
    'O que hoje não caiu, amanhã cai.',
    'Conte as suas vitórias antes de contar as horas.',
    'Quem dorme com um propósito acorda com força.',
  ],
  QuoteTheme.workday: [
    'Trabalhe em silêncio. O resultado fala por você.',
    'Não faça só o que pedem. Faça o que ninguém esquece.',
    'Seja tão bom que não possam te ignorar.',
    'Foco total: o seu futuro depende do que você faz agora.',
    'Entregue mais do que esperam e vá mais longe do que pensam.',
    'Cada tarefa vencida é um degrau rumo ao topo.',
  ],
  QuoteTheme.weekend: [
    'Recarregue as forças. O mundo ainda vai ouvir falar de você.',
    'Abrace quem você ama. É por eles que você luta.',
    'Viva hoje sem culpa. Você conquistou este tempo.',
    'Até os leões descansam antes de caçar.',
    'Alimente a alma. É ela que vence as batalhas.',
    'Ria alto, viva forte, volte gigante.',
  ],
  QuoteTheme.monthStart: [
    'Domine o seu dinheiro desde o primeiro dia.',
    'Escolha uma meta que dê medo e vá atrás dela.',
    'Pague primeiro o seu futuro.',
    'Decida agora como este mês vai ser lembrado.',
    'Comece o mês como quem já sabe que vai ganhar.',
  ],
  QuoteTheme.monthEnd: [
    'Encare os números de frente. Quem encara, vence.',
    'Guarde uma parte, por menor que seja. Isso é poder.',
    'Orgulhe-se: você chegou ao fim e continua de pé.',
    'Aprenda com cada erro e volte imparável.',
    'Feche as contas e abra as asas.',
  ],
};
