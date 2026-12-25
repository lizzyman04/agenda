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
    'Half the day is gone. The best part may be this one.',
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
    'Monday does not scare anyone with a purpose.',
    'It is Monday: show the week who is in charge.',
    'Monday is where winners take the lead.',
    'New week, zero excuses.',
    'Monday: the fresh start you asked for is here.',
  ],
  2: [
    'It is Tuesday: excitement left, discipline stayed.',
    'Tuesday separates those who want from those who do.',
    'Tuesday is for proving that Monday was not luck.',
    'It is Tuesday, and you are still standing.',
    'Tuesday: turn up the power.',
  ],
  3: [
    'It is Wednesday: half the mountain is behind you.',
    'Wednesday is where others stop and you go on.',
    'In the middle of the week, let your courage speak louder.',
    'Wednesday: do not back down now.',
    'It is Wednesday, and quitting is not on the list.',
  ],
  4: [
    'It is Thursday: so little left after so much done.',
    'Thursday is for picking up speed.',
    'Thursday: nobody who came this far turns back.',
    'Thursday calls for grit to the very end.',
    'It is Thursday, and the summit is in sight.',
  ],
  5: [
    'It is Friday: finish like a champion.',
    'Friday is won in the very last minute.',
    'Friday is for saying it out loud: I did it.',
    'Finish strong on Friday and Monday starts in your favor.',
    'It is Friday, and your week deserves a worthy ending.',
  ],
  6: [
    'It is Saturday: knowing how to recharge is winning too.',
    'Saturday is for living what you fight for.',
    'While the world stops, your dream breathes.',
    'Saturday: do for yourself what nobody else will.',
    'It is Saturday, and your life is bigger than work.',
  ],
  7: [
    'It is Sunday: sharpen the axe before the battle.',
    'Sunday is the calm before your next victory.',
    'Sunday, a day to remember why you started.',
    'Great weeks are born on a brave Sunday.',
    'It is Sunday: rest like someone about to win.',
  ],
};
