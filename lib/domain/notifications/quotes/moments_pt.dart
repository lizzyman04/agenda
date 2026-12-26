/// Quote openings for a part of the month or a season, and advice that only
/// fits some moments, in Portuguese.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<MonthPart, List<String>> monthsPt = {
  MonthPart.start: [
    'Crie hoje uma versão nova de você.',
    'Escreva uma história que dê orgulho.',
    'O caminho está aberto. Não peça licença.',
    'Chega de adiar. A sua hora é esta.',
    'O placar zerou. Vá buscar a vitória.',
    'Você fez uma promessa. Cumpra.',
  ],
  MonthPart.middle: [
    'Você já está no caminho. A virada é agora.',
    'Quem tem coragem dobra a aposta.',
    'Ainda há tempo para surpreender todo mundo.',
    'Este é o teste. Passe nele.',
    'É no meio do caminho que nascem os gigantes.',
    'O que falta vale o dobro do que passou.',
  ],
  MonthPart.end: [
    'O tempo acaba, a sua força não.',
    'Dê o golpe final.',
    'Termine de cabeça erguida.',
    'É aqui que o esforço vira resultado.',
    'Os últimos passos são os que definem o campeão.',
    'Feche esta porta e saia por ela vencendo.',
  ],
  MonthPart.between: [
    'Nenhum dia é pequeno para quem sonha grande.',
    'Um dia comum é onde se constrói o extraordinário.',
    'Hoje pode ser o dia mais importante da sua vida.',
    'O tempo está correndo. Corra mais que ele.',
    'Este dia não volta. Deixe a sua marca nele.',
    'Cada dia é um tijolo do seu império.',
  ],
};

const Map<Season, List<String>> seasonsPt = {
  Season.spring: [
    'Chegou a sua hora de florescer.',
    'Nenhuma tempestade vence quem sabe renascer.',
    'Tudo o que resistiu floresce. Você também.',
    'Nenhuma flor pede permissão para abrir.',
    'O que você enterrou era semente.',
    'Volte mais forte, como tudo o que renasce.',
    'Toda flor foi, antes, uma longa espera.',
  ],
  Season.summer: [
    'Brilhe sem pedir desculpa.',
    'Que a sua vontade arda mais que o sol.',
    'Seja fogo, não fumaça.',
    'O sol não compete com ninguém. Só brilha.',
    'Você tem energia. Use até a última gota.',
    'O calor maior vem de dentro.',
    'Não fique na sombra de ninguém.',
  ],
  Season.autumn: [
    'Deixe cair o que não te deixa subir.',
    'Perder folhas não mata a árvore.',
    'É tempo de colher o que a coragem plantou.',
    'Solte tudo, menos a raiz.',
    'Só cai o que já não serve.',
    'Mude sem medo.',
    'Troque de pele e siga em frente.',
  ],
  Season.winter: [
    'Quando tudo esfria, o fogo é você.',
    'Nenhum vento derruba quem tem raiz.',
    'Os fortes são feitos nos dias difíceis.',
    'Construa em silêncio e vença em voz alta.',
    'Nada de difícil dura para sempre. A sua força, sim.',
    'Enquanto tudo congela, avance.',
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
    'Decida agora como este tempo vai ser lembrado.',
    'Comece como quem já sabe que vai ganhar.',
  ],
  QuoteTheme.monthEnd: [
    'Encare os números de frente. Quem encara, vence.',
    'Guarde uma parte, por menor que seja. Isso é poder.',
    'Orgulhe-se: você chegou ao fim e continua de pé.',
    'Aprenda com cada erro e volte imparável.',
    'Feche as contas e abra as asas.',
  ],
};
