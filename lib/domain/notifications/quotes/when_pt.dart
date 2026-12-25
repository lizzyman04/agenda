/// Quote openings for an hour or a weekday, in Portuguese.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<DayPeriod, List<String>> periodsPt = {
  DayPeriod.morning: [
    'Levante-se: o dia pertence a quem começa.',
    'A manhã é de quem decide vencer.',
    'O sol já fez a parte dele. Faça a sua.',
    'Você acordou. Já é uma chance que muitos não tiveram.',
    'O dia nasceu sem dono. Tome posse dele.',
    'Enquanto muitos hesitam, você começa.',
    'Esta manhã pode mudar o resto da sua vida.',
    'Ninguém vai viver este dia por você.',
    'Acorde a força que você tem guardada.',
    'O dia começa quando você decide.',
  ],
  DayPeriod.afternoon: [
    'O dia ainda não acabou, e você também não.',
    'É agora que os fortes continuam.',
    'Metade do dia passou. A melhor parte pode ser esta.',
    'Cansaço passa. Orgulho de ter feito fica.',
    'Muitos param à tarde. Você não.',
    'Ainda há dia, ainda há luta.',
    'Esta tarde pode salvar o dia inteiro.',
    'Levante a cabeça e volte com tudo.',
    'O jogo só termina quando você para.',
    'Respire fundo e ataque de novo.',
  ],
  DayPeriod.evening: [
    'Você resistiu a mais um dia. Isso é força.',
    'A noite é onde os fortes se refazem.',
    'Hoje você lutou. Agora se prepare para vencer.',
    'O dia acaba, a sua história não.',
    'Durma com orgulho, acorde com fome de vencer.',
    'Toda grande virada começa numa noite de decisão.',
    'Se hoje doeu, foi porque você cresceu.',
    'As estrelas só aparecem no escuro.',
    'Olhe para trás: você já foi mais longe do que achava.',
    'Amanhã começa na decisão desta noite.',
  ],
};

/// Keyed by `DateTime.weekday`.
const Map<int, List<String>> weekdaysPt = {
  1: [
    'Segunda-feira não assusta quem tem um propósito.',
    'É segunda: mostre à semana quem manda.',
    'Segunda é onde os vencedores saem na frente.',
    'Semana nova, zero desculpas.',
    'Segunda-feira: o recomeço que você pediu chegou.',
  ],
  2: [
    'É terça: a empolgação passou, a disciplina ficou.',
    'Terça-feira separa quem quer de quem faz.',
    'Terça é dia de provar que segunda não foi sorte.',
    'É terça, e você continua de pé.',
    'Terça-feira: aumente a força.',
  ],
  3: [
    'É quarta: metade da montanha já ficou para trás.',
    'Quarta-feira é onde muitos param e você segue.',
    'No meio da semana, a sua coragem fala mais alto.',
    'Quarta-feira: não recue agora.',
    'É quarta, e desistir não está na lista.',
  ],
  4: [
    'É quinta: falta pouco para quem já fez tanto.',
    'Quinta-feira é dia de acelerar.',
    'Quinta: quem chegou até aqui não volta atrás.',
    'Quinta-feira pede garra até o fim.',
    'É quinta, e o topo já está à vista.',
  ],
  5: [
    'É sexta: termine como um campeão.',
    'Sexta-feira se vence até o último minuto.',
    'Sexta é dia de bater no peito: eu fiz.',
    'Quem termina forte na sexta começa na frente na segunda.',
    'É sexta, e a sua semana merece um final à altura.',
  ],
  6: [
    'É sábado: vitória também é saber recarregar.',
    'Sábado é o dia de viver aquilo por que você luta.',
    'Enquanto o mundo para, o seu sonho respira.',
    'Sábado: faça por você o que ninguém fará.',
    'É sábado, e a sua vida é maior que o trabalho.',
  ],
  7: [
    'É domingo: afie o machado antes da batalha.',
    'Domingo é a calma antes da sua próxima vitória.',
    'Domingo, dia de lembrar por que você começou.',
    'Grandes semanas nascem num domingo de coragem.',
    'É domingo: descanse como quem vai vencer.',
  ],
};
