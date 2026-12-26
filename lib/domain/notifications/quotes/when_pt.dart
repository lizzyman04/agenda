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
    'A melhor parte do dia pode ser esta.',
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
    'Quem tem um propósito não teme recomeços.',
    'Mostre à semana quem manda.',
    'Os vencedores saem na frente enquanto os outros reclamam.',
    'Página em branco, zero desculpas.',
    'O recomeço que você pediu chegou.',
  ],
  2: [
    'A empolgação passou. A disciplina ficou.',
    'Há quem queira e há quem faça. Faça.',
    'Prove que o bom começo não foi sorte.',
    'Você continua de pé, e isso assusta os obstáculos.',
    'Aumente a força. Você ainda nem mostrou tudo.',
  ],
  3: [
    'Metade da montanha já ficou para trás.',
    'Aqui muitos param, e você segue.',
    'Quando o caminho pesa, a coragem fala mais alto.',
    'Não recue agora.',
    'Desistir não está na sua lista.',
  ],
  4: [
    'Falta pouco para quem já fez tanto.',
    'É hora de acelerar.',
    'Quem chegou até aqui não volta atrás.',
    'Garra até o fim. O resto é detalhe.',
    'O topo já está à vista.',
  ],
  5: [
    'Termine como um campeão.',
    'A vitória se decide no último minuto.',
    'Bata no peito e diga: eu fiz.',
    'Quem termina forte começa na frente.',
    'O seu esforço merece um final à altura.',
  ],
  6: [
    'Vitória também é saber recarregar.',
    'Viva hoje aquilo por que você luta.',
    'Enquanto o mundo para, o seu sonho respira.',
    'Faça por você o que ninguém fará.',
    'A sua vida é maior que o trabalho.',
  ],
  7: [
    'Afie o machado antes da batalha.',
    'Esta é a calma antes da sua próxima vitória.',
    'Lembre por que você começou.',
    'Grandes semanas nascem de um instante de coragem.',
    'Descanse como quem vai vencer.',
  ],
};
