/// Half of the globe, which decides the season.
enum Hemisphere { north, south }

/// The hemisphere of an IANA [timeZone] name, or null when the name says
/// nothing about it (`UTC`, for example).
///
/// The device's time zone is the only hint used: no location is ever read.
Hemisphere? hemisphereOf(String timeZone) {
  final cut = timeZone.indexOf('/');
  if (cut < 0 || timeZone.startsWith('Etc/')) return null;
  final area = timeZone.substring(0, cut);
  final place = timeZone.substring(cut + 1);
  final south =
      area == 'Antarctica' ||
      area == 'Australia' ||
      (_southernPlaces[area]?.contains(place) ?? false);
  return south ? Hemisphere.south : Hemisphere.north;
}

/// Places south of the equator in the time zone database, by area.
const Map<String, Set<String>> _southernPlaces = {
  'Africa': {
    'Blantyre',
    'Brazzaville',
    'Bujumbura',
    'Dar_es_Salaam',
    'Gaborone',
    'Harare',
    'Johannesburg',
    'Kigali',
    'Kinshasa',
    'Luanda',
    'Lubumbashi',
    'Lusaka',
    'Maputo',
    'Maseru',
    'Mbabane',
    'Nairobi',
    'Windhoek',
  },
  'America': {
    'Araguaina',
    'Argentina/Buenos_Aires',
    'Argentina/Catamarca',
    'Argentina/ComodRivadavia',
    'Argentina/Cordoba',
    'Argentina/Jujuy',
    'Argentina/La_Rioja',
    'Argentina/Mendoza',
    'Argentina/Rio_Gallegos',
    'Argentina/Salta',
    'Argentina/San_Juan',
    'Argentina/San_Luis',
    'Argentina/Tucuman',
    'Argentina/Ushuaia',
    'Asuncion',
    'Bahia',
    'Belem',
    'Buenos_Aires',
    'Campo_Grande',
    'Catamarca',
    'Cordoba',
    'Coyhaique',
    'Cuiaba',
    'Eirunepe',
    'Fortaleza',
    'Guayaquil',
    'Jujuy',
    'La_Paz',
    'Lima',
    'Maceio',
    'Manaus',
    'Mendoza',
    'Montevideo',
    'Noronha',
    'Porto_Acre',
    'Porto_Velho',
    'Punta_Arenas',
    'Recife',
    'Rio_Branco',
    'Rosario',
    'Santarem',
    'Santiago',
    'Sao_Paulo',
  },
  'Asia': {
    'Dili',
    'Jakarta',
    'Jayapura',
    'Makassar',
    'Pontianak',
    'Ujung_Pandang',
  },
  'Atlantic': {
    'South_Georgia',
    'St_Helena',
    'Stanley',
  },
  'Brazil': {
    'Acre',
    'DeNoronha',
    'East',
    'West',
  },
  'Indian': {
    'Antananarivo',
    'Chagos',
    'Christmas',
    'Cocos',
    'Comoro',
    'Kerguelen',
    'Mahe',
    'Mauritius',
    'Mayotte',
    'Reunion',
  },
  'Pacific': {
    'Apia',
    'Auckland',
    'Bougainville',
    'Chatham',
    'Easter',
    'Efate',
    'Enderbury',
    'Fakaofo',
    'Fiji',
    'Funafuti',
    'Galapagos',
    'Gambier',
    'Guadalcanal',
    'Kanton',
    'Marquesas',
    'Nauru',
    'Niue',
    'Norfolk',
    'Noumea',
    'Pago_Pago',
    'Pitcairn',
    'Port_Moresby',
    'Rarotonga',
    'Samoa',
    'Tahiti',
    'Tongatapu',
    'Wallis',
  },
};
