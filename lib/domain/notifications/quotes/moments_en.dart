/// Quote openings for a part of the month or a season, and advice that only
/// fits some moments, in English.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<MonthPart, List<String>> monthsEn = {
  MonthPart.start: [
    'New month, new version of you.',
    'The month has begun: write a story you will be proud of.',
    'A whole month ahead of you. Do not ask permission.',
    'This is the month you stop putting it off.',
    'The score is back to zero. Go get the win.',
    'A new month is a promise. Keep yours.',
  ],
  MonthPart.middle: [
    'Half the month is gone. The comeback starts now.',
    'Mid-month: the brave double down.',
    'Half a month is left to surprise everyone.',
    'The middle of the month is a test. Pass it.',
    'Giants are made in the middle of the road.',
    'Half is gone. Make the other half count twice.',
  ],
  MonthPart.end: [
    'The month is ending. Your strength is not.',
    'Last days of the month: land the final blow.',
    'Finish this month with your head held high.',
    'The end of the month is where effort becomes results.',
    'The last steps are the ones that make a champion.',
    'The month is closing its door. Walk out a winner.',
  ],
  MonthPart.between: [
    'No day of the month is small for a big dreamer.',
    'Ordinary days are where the extraordinary is built.',
    'Today could be the most important day of this month.',
    'The month is running. Run faster.',
    'This day will not come back. Leave your mark on it.',
    'Every day of the month is a brick in your empire.',
  ],
};

const Map<Season, List<String>> seasonsEn = {
  Season.spring: [
    'It is spring: your time to bloom has come.',
    'Spring proves that no winter ever wins.',
    'In spring, all that endured will bloom. So will you.',
    'No flower asks permission to open.',
    'Spring: what you buried was a seed.',
    'Like spring, come back stronger.',
    'Every spring was once a long wait.',
  ],
  Season.summer: [
    'It is summer: shine without apologizing.',
    'Summer burns, and so does your will.',
    'This summer, be the fire, not the smoke.',
    'The sun competes with no one. It just shines.',
    'Summer is energy. Use yours to the last drop.',
    'It is summer, and the greatest heat comes from within.',
    'This summer, stay out of the shadow of others.',
  ],
  Season.autumn: [
    'It is autumn: drop what keeps you from rising.',
    'Autumn shows that losing leaves does not kill the tree.',
    'Autumn is for harvesting what courage planted.',
    'Like a tree in autumn, let go of all but your roots.',
    'In autumn, only what no longer serves you falls.',
    'It is autumn: change without fear.',
    'This autumn, shed the old skin and move forward.',
  ],
  Season.winter: [
    'It is winter, and you are the fire.',
    'Winter cannot knock down what has roots.',
    'The strong are made in winter.',
    'This winter, build in silence and win out loud.',
    'No winter lasts forever. Your strength does.',
    'It is winter: while everything freezes, advance.',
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
    'Decide now how this month will be remembered.',
    'Start the month like someone who knows they will win.',
  ],
  QuoteTheme.monthEnd: [
    'Look the numbers in the eye. Those who do, win.',
    'Save a part, however small. That is power.',
    'Be proud: you reached the end and you are still standing.',
    'Learn from every mistake and come back unstoppable.',
    'Close the accounts and open your wings.',
  ],
};
