/// Quote openings for a part of the month or a season, and advice that only
/// fits some moments, in English.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<MonthPart, List<String>> monthsEn = {
  MonthPart.start: [
    'Build a new version of yourself today.',
    'Write a story you will be proud of.',
    'The road is open. Do not ask permission.',
    'No more putting it off. Your time is now.',
    'The score is back to zero. Go get the win.',
    'You made a promise. Keep it.',
  ],
  MonthPart.middle: [
    'You are already on the road. The comeback starts now.',
    'The brave double down.',
    'There is still time to surprise everyone.',
    'This is the test. Pass it.',
    'Giants are made in the middle of the road.',
    'What is left counts twice as much as what is gone.',
  ],
  MonthPart.end: [
    'Time runs out. Your strength does not.',
    'Land the final blow.',
    'Finish with your head held high.',
    'This is where effort becomes results.',
    'The last steps are the ones that make a champion.',
    'Close this door and walk out a winner.',
  ],
  MonthPart.between: [
    'No day is small for a big dreamer.',
    'Ordinary days are where the extraordinary is built.',
    'Today could be the most important day of your life.',
    'Time is running. Run faster.',
    'This day will not come back. Leave your mark on it.',
    'Every day is a brick in your empire.',
  ],
};

const Map<Season, List<String>> seasonsEn = {
  Season.spring: [
    'Your time to bloom has come.',
    'No storm beats someone who knows how to begin again.',
    'All that endured will bloom. So will you.',
    'No flower asks permission to open.',
    'What you buried was a seed.',
    'Come back stronger, like all that is reborn.',
    'Every flower was once a long wait.',
  ],
  Season.summer: [
    'Shine without apologizing.',
    'Let your will burn hotter than the sun.',
    'Be the fire, not the smoke.',
    'The sun competes with no one. It just shines.',
    'You have the energy. Use it to the last drop.',
    'The greatest heat comes from within.',
    'Stay out of the shadow of others.',
  ],
  Season.autumn: [
    'Drop what keeps you from rising.',
    'Losing leaves does not kill the tree.',
    'It is time to harvest what courage planted.',
    'Let go of all but your roots.',
    'Only what no longer serves you falls away.',
    'Change without fear.',
    'Shed the old skin and move forward.',
  ],
  Season.winter: [
    'When everything turns cold, you are the fire.',
    'No wind knocks down what has roots.',
    'The strong are made on the hard days.',
    'Build in silence and win out loud.',
    'Nothing hard lasts forever. Your strength does.',
    'While everything freezes, advance.',
    'The cold is a test. Your will is the answer.',
  ],
};

const Map<QuoteTheme, List<String>> themedEn = {
  QuoteTheme.morning: [
    'Win the first hour and the day is yours.',
    'Face the hardest thing first. The rest will fear you.',
    'Begin now. Courage joins you on the way.',
    'Get up with a mission, not a list of complaints.',
    'Duty first, then the world.',
    'Give the day your best before it asks.',
    'Leave the bed like someone with an empire to build.',
    'The first step of the morning beats a thousand doubts.',
  ],
  QuoteTheme.afternoon: [
    'One more. Just one more. That is how you win.',
    'Finish what others would walk away from.',
    'The second wind is real. Go and get it.',
    'Do not surrender the day. It can still be yours.',
    'Those who finish tired finish proud.',
    'This is the hour when champions show up.',
    'Ten minutes of grit can still turn the game.',
    'Do not stop when you are tired. Stop when you are done.',
  ],
  QuoteTheme.evening: [
    'Rest, warrior. Tomorrow the fight is yours.',
    'Forgive what went wrong and come back stronger.',
    'Resting is not quitting. It is reloading to win.',
    'Decide now who you will be tomorrow.',
    'Close your eyes knowing you did not give up.',
    'What did not fall today will fall tomorrow.',
    'Count your victories before you count the hours.',
    'Sleep with a purpose and you will wake with strength.',
  ],
  QuoteTheme.workday: [
    'Work in silence. Let the results speak.',
    'Do not just do what they ask. Do what they never forget.',
    'Be so good that they cannot ignore you.',
    'Full focus: your future depends on what you do now.',
    'Deliver more than they expect and go further than they think.',
    'Every task you beat is a step toward the top.',
  ],
  QuoteTheme.weekend: [
    'Recharge. The world has yet to hear about you.',
    'Hold the people you love. They are why you fight.',
    'Live today without guilt. You earned this time.',
    'Even lions rest before the hunt.',
    'Feed your soul. It is what wins battles.',
    'Laugh loud, live strong, come back a giant.',
  ],
  QuoteTheme.monthStart: [
    'Master your money from the very first day.',
    'Pick a goal that scares you and go after it.',
    'Pay your future first.',
    'Decide now how these days will be remembered.',
    'Start like someone who knows they will win.',
  ],
  QuoteTheme.monthEnd: [
    'Look the numbers in the eye. Those who do, win.',
    'Save a part, however small. That is power.',
    'Be proud: you reached the end and you are still standing.',
    'Learn from every mistake and come back unstoppable.',
    'Close the accounts and open your wings.',
  ],
};
