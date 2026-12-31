import 'package:agenda/domain/notifications/planning/quote_picker.dart';

/// How far a goal with a close deadline is.
enum GoalStage { start, middle, close, lastDays }

/// The last week is its own stage, unless the goal is almost there.
GoalStage goalStage({required double progress, required int daysLeft}) =>
    switch (progress) {
      >= 0.75 => GoalStage.close,
      _ when daysLeft <= 7 => GoalStage.lastDays,
      >= 0.35 => GoalStage.middle,
      _ => GoalStage.start,
    };

/// A push towards a goal, in English for `'en'` and Portuguese otherwise.
/// The same [slot] gives the same quote.
String goalQuote(String localeCode, GoalStage stage, int slot) =>
    pickQuote((localeCode == 'en' ? _en : _pt)[stage]!, slot, _seed)!;

const int _seed = 135;

const Map<GoalStage, List<String>> _pt = {
  GoalStage.start: [
    'O primeiro valor guardado é o que muda tudo. Separe-o hoje.',
    'Ninguém junta de uma vez. Junta quem começa.',
    'Guarde antes de gastar. O que sobra nunca chega.',
    'Você já escolheu o destino. Agora dê o primeiro passo.',
    'Um valor pequeno hoje vale mais do que um plano perfeito amanhã.',
  ],
  GoalStage.middle: [
    'Você já provou que consegue. Continue.',
    'Metade do caminho é onde muitos param. Você não.',
    'Cada não a uma compra é um sim ao que você quer.',
    'O que você já guardou é prova, não sorte.',
    'Não mexa no que já juntou. Some mais um pouco.',
  ],
  GoalStage.close: [
    'Falta pouco. Termine o que começou.',
    'Você já vê a chegada. Não desacelere agora.',
    'Mais um esforço e isto é seu.',
    'Quem chegou até aqui não volta para trás.',
    'O último pedaço é o que faz valer todos os outros.',
  ],
  GoalStage.lastDays: [
    'O prazo está perto. Decida hoje o que pode esperar.',
    'Corte um gasto agora e ponha esse dinheiro no objetivo.',
    'Ainda dá para avançar muito. Comece pelo que tem na mão.',
    'Cobre o que lhe devem. Venda o que não usa. Mexa-se.',
    'Chegar perto também conta. Guarde o que puder hoje.',
  ],
};

const Map<GoalStage, List<String>> _en = {
  GoalStage.start: [
    'The first amount you save changes everything. Set it aside today.',
    'Nobody saves it all at once. Those who start get there.',
    'Save before you spend. What is left over is never enough.',
    'You have chosen where to go. Now take the first step.',
    'A small amount today beats a perfect plan tomorrow.',
  ],
  GoalStage.middle: [
    'You have proved you can do it. Keep going.',
    'Halfway is where many stop. Not you.',
    'Every no to a purchase is a yes to what you want.',
    'What you have saved is proof, not luck.',
    'Leave what you saved alone. Add a little more.',
  ],
  GoalStage.close: [
    'Almost there. Finish what you started.',
    'You can see the finish line. Do not slow down now.',
    'One more push and it is yours.',
    'You did not come this far to turn back.',
    'The last part makes all the others count.',
  ],
  GoalStage.lastDays: [
    'The deadline is close. Decide today what can wait.',
    'Cut one expense now and put that money in the goal.',
    'You can still get a long way. Start with what you have.',
    'Collect what you are owed. Sell what you do not use. Move.',
    'Getting close counts too. Save what you can today.',
  ],
};
