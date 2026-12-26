/// Quote openings for an hour or a weekday, in English.
library;

import 'package:agenda/domain/notifications/quotes/quote_moment.dart';

const Map<DayPeriod, List<String>> periodsEn = {
  DayPeriod.morning: [
    'Get up: the day belongs to those who begin.',
    'The morning belongs to those who decide to win.',
    'The sun has done its part. Now do yours.',
    'You woke up. That is a chance many never got.',
    'The day was born without an owner. Claim it.',
    'While others hesitate, you begin.',
    'This morning can change the rest of your life.',
    'Nobody else will live this day for you.',
    'Wake up the strength you have been holding back.',
    'The day starts when you decide it does.',
  ],
  DayPeriod.afternoon: [
    'The day is not over, and neither are you.',
    'This is when the strong keep going.',
    'This may be the best part of the day.',
    'Tiredness fades. Pride in the work stays.',
    'Many stop in the afternoon. Not you.',
    'There is still daylight, and still a fight.',
    'This afternoon can save the whole day.',
    'Lift your head and come back with everything.',
    'The game only ends when you stop.',
    'Take a deep breath and attack again.',
  ],
  DayPeriod.evening: [
    'You made it through another day. That is strength.',
    'Night is where the strong rebuild.',
    'Today you fought. Now get ready to win.',
    'The day ends. Your story does not.',
    'Sleep proud, wake up hungry to win.',
    'Every great comeback starts with one night of decision.',
    'If today hurt, it is because you grew.',
    'Stars only show up in the dark.',
    'Look back: you went further than you thought you could.',
    'Tomorrow begins with the decision you make tonight.',
  ],
};

/// Keyed by `DateTime.weekday`.
const Map<int, List<String>> weekdaysEn = {
  1: [
    'A purpose is stronger than any fresh start.',
    'Show the week who is in charge.',
    'Winners take the lead while others complain.',
    'Blank page, zero excuses.',
    'The fresh start you asked for is here.',
  ],
  2: [
    'Excitement left. Discipline stayed.',
    'Some want it, some do it. Do it.',
    'Prove that the good start was not luck.',
    'You are still standing, and that scares every obstacle.',
    'Turn up the power. You have not shown it all yet.',
  ],
  3: [
    'Half the mountain is behind you.',
    'This is where others stop and you go on.',
    'When the road gets heavy, let your courage speak louder.',
    'Do not back down now.',
    'Quitting is not on your list.',
  ],
  4: [
    'So little left after so much done.',
    'It is time to pick up speed.',
    'Nobody who came this far turns back.',
    'Grit to the very end. The rest is detail.',
    'The summit is in sight.',
  ],
  5: [
    'Finish like a champion.',
    'Victory is decided in the very last minute.',
    'Say it out loud: I did it.',
    'Finish strong and you start ahead.',
    'Your effort deserves a worthy ending.',
  ],
  6: [
    'Knowing how to recharge is winning too.',
    'Live today what you fight for.',
    'While the world stops, your dream breathes.',
    'Do for yourself what nobody else will.',
    'Your life is bigger than work.',
  ],
  7: [
    'Sharpen the axe before the battle.',
    'This is the calm before your next victory.',
    'Remember why you started.',
    'Great weeks are born from one brave moment.',
    'Rest like someone about to win.',
  ],
};
