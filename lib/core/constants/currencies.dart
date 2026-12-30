/// A currency the user can pick: ISO 4217 code, symbol and name.
class Currency {
  const Currency(this.code, this.symbol, this._namePt, this._nameEn);

  final String code;

  /// Shown next to every amount. Always left to right, so it never reorders
  /// the digits next to it.
  final String symbol;

  final String _namePt;
  final String _nameEn;

  String nameIn(String languageCode) =>
      languageCode == 'en' ? _nameEn : _namePt;

  /// Whether [query] is part of the code, the symbol or either name. Case and
  /// accents do not matter.
  bool matches(String query) => _plain(
    '$code $symbol $_namePt $_nameEn',
  ).contains(_plain(query.trim()));

  static const String _accented = 'áàâãäéèêíîóôõöúüçñł';
  static const String _bare = 'aaaaaeeeiioooouucnl';

  static String _plain(String text) =>
      text.toLowerCase().split('').map((c) {
        final i = _accented.indexOf(c);
        return i < 0 ? c : _bare[i];
      }).join();
}

/// Every currency on offer, the most likely ones first, then by code.
abstract final class Currencies {
  /// Used until the user picks another.
  static const Currency fallback = Currency(
    'MZN',
    'MT',
    'Metical moçambicano',
    'Mozambican metical',
  );

  static Currency byCode(Object? code) =>
      all.firstWhere((c) => c.code == code, orElse: () => fallback);

  static const List<Currency> all = [
    fallback,
    Currency('USD', r'$', 'Dólar americano', 'US dollar'),
    Currency('EUR', '€', 'Euro', 'Euro'),
    Currency('ZAR', 'R', 'Rand sul-africano', 'South African rand'),
    Currency('BRL', r'R$', 'Real brasileiro', 'Brazilian real'),
    Currency('AOA', 'Kz', 'Kwanza angolano', 'Angolan kwanza'),
    Currency('CVE', 'Esc', 'Escudo cabo-verdiano', 'Cape Verdean escudo'),
    Currency('STN', 'Db', 'Dobra são-tomense', 'São Tomé and Príncipe dobra'),
    Currency('GBP', '£', 'Libra esterlina', 'British pound'),
    Currency('CNY', '¥', 'Yuan chinês', 'Chinese yuan'),
    Currency('AED', 'AED', 'Dirham dos Emirados', 'UAE dirham'),
    Currency('AFN', 'AFN', 'Afegane', 'Afghan afghani'),
    Currency('ALL', 'L', 'Lek albanês', 'Albanian lek'),
    Currency('AMD', '֏', 'Dram armênio', 'Armenian dram'),
    Currency('ARS', r'AR$', 'Peso argentino', 'Argentine peso'),
    Currency('AUD', r'A$', 'Dólar australiano', 'Australian dollar'),
    Currency('AWG', 'ƒ', 'Florim de Aruba', 'Aruban florin'),
    Currency('AZN', '₼', 'Manat azeri', 'Azerbaijani manat'),
    Currency('BAM', 'KM', 'Marco da Bósnia', 'Bosnian convertible mark'),
    Currency('BBD', r'Bds$', 'Dólar de Barbados', 'Barbadian dollar'),
    Currency('BDT', '৳', 'Taka do Bangladesh', 'Bangladeshi taka'),
    Currency('BHD', 'BD', 'Dinar do Bahrein', 'Bahraini dinar'),
    Currency('BIF', 'FBu', 'Franco do Burundi', 'Burundian franc'),
    Currency('BMD', r'BD$', 'Dólar das Bermudas', 'Bermudian dollar'),
    Currency('BND', r'B$', 'Dólar do Brunei', 'Brunei dollar'),
    Currency('BOB', 'Bs', 'Boliviano', 'Bolivian boliviano'),
    Currency('BSD', r'B$', 'Dólar das Bahamas', 'Bahamian dollar'),
    Currency('BTN', 'Nu', 'Ngultrum do Butão', 'Bhutanese ngultrum'),
    Currency('BWP', 'P', 'Pula do Botsuana', 'Botswana pula'),
    Currency('BYN', 'Br', 'Rublo bielorrusso', 'Belarusian ruble'),
    Currency('BZD', r'BZ$', 'Dólar de Belize', 'Belize dollar'),
    Currency('CAD', r'C$', 'Dólar canadense', 'Canadian dollar'),
    Currency('CDF', 'FC', 'Franco congolês', 'Congolese franc'),
    Currency('CHF', 'CHF', 'Franco suíço', 'Swiss franc'),
    Currency('CLP', r'CL$', 'Peso chileno', 'Chilean peso'),
    Currency('COP', r'CO$', 'Peso colombiano', 'Colombian peso'),
    Currency('CRC', '₡', 'Colón da Costa Rica', 'Costa Rican colón'),
    Currency('CUP', r'CU$', 'Peso cubano', 'Cuban peso'),
    Currency('CZK', 'Kč', 'Coroa tcheca', 'Czech koruna'),
    Currency('DJF', 'Fdj', 'Franco do Djibuti', 'Djiboutian franc'),
    Currency('DKK', 'kr', 'Coroa dinamarquesa', 'Danish krone'),
    Currency('DOP', r'RD$', 'Peso dominicano', 'Dominican peso'),
    Currency('DZD', 'DA', 'Dinar argelino', 'Algerian dinar'),
    Currency('EGP', 'E£', 'Libra egípcia', 'Egyptian pound'),
    Currency('ERN', 'Nfk', 'Nakfa da Eritreia', 'Eritrean nakfa'),
    Currency('ETB', 'Br', 'Birr etíope', 'Ethiopian birr'),
    Currency('FJD', r'FJ$', 'Dólar de Fiji', 'Fijian dollar'),
    Currency('FKP', '£', 'Libra das Malvinas', 'Falkland Islands pound'),
    Currency('GEL', '₾', 'Lari georgiano', 'Georgian lari'),
    Currency('GHS', '₵', 'Cedi do Gana', 'Ghanaian cedi'),
    Currency('GIP', '£', 'Libra de Gibraltar', 'Gibraltar pound'),
    Currency('GMD', 'D', 'Dalasi da Gâmbia', 'Gambian dalasi'),
    Currency('GNF', 'FG', 'Franco da Guiné', 'Guinean franc'),
    Currency('GTQ', 'Q', 'Quetzal da Guatemala', 'Guatemalan quetzal'),
    Currency('GYD', r'G$', 'Dólar da Guiana', 'Guyanese dollar'),
    Currency('HKD', r'HK$', 'Dólar de Hong Kong', 'Hong Kong dollar'),
    Currency('HNL', 'L', 'Lempira das Honduras', 'Honduran lempira'),
    Currency('HTG', 'G', 'Gourde do Haiti', 'Haitian gourde'),
    Currency('HUF', 'Ft', 'Forint húngaro', 'Hungarian forint'),
    Currency('IDR', 'Rp', 'Rupia indonésia', 'Indonesian rupiah'),
    Currency('ILS', '₪', 'Novo shekel israelense', 'Israeli new shekel'),
    Currency('INR', '₹', 'Rupia indiana', 'Indian rupee'),
    Currency('IQD', 'IQD', 'Dinar iraquiano', 'Iraqi dinar'),
    Currency('IRR', 'IRR', 'Rial iraniano', 'Iranian rial'),
    Currency('ISK', 'kr', 'Coroa islandesa', 'Icelandic króna'),
    Currency('JMD', r'J$', 'Dólar jamaicano', 'Jamaican dollar'),
    Currency('JOD', 'JD', 'Dinar jordaniano', 'Jordanian dinar'),
    Currency('JPY', '¥', 'Iene japonês', 'Japanese yen'),
    Currency('KES', 'KSh', 'Xelim queniano', 'Kenyan shilling'),
    Currency('KGS', 'som', 'Som do Quirguistão', 'Kyrgyzstani som'),
    Currency('KHR', '៛', 'Riel do Camboja', 'Cambodian riel'),
    Currency('KMF', 'CF', 'Franco das Comores', 'Comorian franc'),
    Currency('KPW', '₩', 'Won norte-coreano', 'North Korean won'),
    Currency('KRW', '₩', 'Won sul-coreano', 'South Korean won'),
    Currency('KWD', 'KD', 'Dinar do Kuwait', 'Kuwaiti dinar'),
    Currency('KYD', r'CI$', 'Dólar das Ilhas Cayman', 'Cayman Islands dollar'),
    Currency('KZT', '₸', 'Tenge do Cazaquistão', 'Kazakhstani tenge'),
    Currency('LAK', '₭', 'Kip do Laos', 'Lao kip'),
    Currency('LBP', 'L£', 'Libra libanesa', 'Lebanese pound'),
    Currency('LKR', 'Rs', 'Rupia do Sri Lanka', 'Sri Lankan rupee'),
    Currency('LRD', r'L$', 'Dólar liberiano', 'Liberian dollar'),
    Currency('LSL', 'L', 'Loti do Lesoto', 'Lesotho loti'),
    Currency('LYD', 'LD', 'Dinar líbio', 'Libyan dinar'),
    Currency('MAD', 'DH', 'Dirham marroquino', 'Moroccan dirham'),
    Currency('MDL', 'L', 'Leu moldavo', 'Moldovan leu'),
    Currency('MGA', 'Ar', 'Ariary de Madagascar', 'Malagasy ariary'),
    Currency('MKD', 'den', 'Dinar macedônio', 'Macedonian denar'),
    Currency('MMK', 'K', 'Kyat de Mianmar', 'Myanmar kyat'),
    Currency('MNT', '₮', 'Tugrik da Mongólia', 'Mongolian tögrög'),
    Currency('MOP', r'MOP$', 'Pataca de Macau', 'Macanese pataca'),
    Currency('MRU', 'UM', 'Ouguiya da Mauritânia', 'Mauritanian ouguiya'),
    Currency('MUR', 'Rs', 'Rupia de Maurício', 'Mauritian rupee'),
    Currency('MVR', 'Rf', 'Rufia das Maldivas', 'Maldivian rufiyaa'),
    Currency('MWK', 'MK', 'Kwacha do Malawi', 'Malawian kwacha'),
    Currency('MXN', r'MX$', 'Peso mexicano', 'Mexican peso'),
    Currency('MYR', 'RM', 'Ringgit da Malásia', 'Malaysian ringgit'),
    Currency('NAD', r'N$', 'Dólar da Namíbia', 'Namibian dollar'),
    Currency('NGN', '₦', 'Naira da Nigéria', 'Nigerian naira'),
    Currency('NIO', r'C$', 'Córdoba da Nicarágua', 'Nicaraguan córdoba'),
    Currency('NOK', 'kr', 'Coroa norueguesa', 'Norwegian krone'),
    Currency('NPR', 'Rs', 'Rupia nepalesa', 'Nepalese rupee'),
    Currency('NZD', r'NZ$', 'Dólar da Nova Zelândia', 'New Zealand dollar'),
    Currency('OMR', 'RO', 'Rial de Omã', 'Omani rial'),
    Currency('PAB', 'B/.', 'Balboa do Panamá', 'Panamanian balboa'),
    Currency('PEN', 'S/', 'Sol peruano', 'Peruvian sol'),
    Currency('PGK', 'K', 'Kina da Papua-Nova Guiné', 'Papua New Guinean kina'),
    Currency('PHP', '₱', 'Peso filipino', 'Philippine peso'),
    Currency('PKR', 'Rs', 'Rupia paquistanesa', 'Pakistani rupee'),
    Currency('PLN', 'zł', 'Zloty polonês', 'Polish złoty'),
    Currency('PYG', '₲', 'Guarani do Paraguai', 'Paraguayan guaraní'),
    Currency('QAR', 'QR', 'Rial do Catar', 'Qatari riyal'),
    Currency('RON', 'lei', 'Leu romeno', 'Romanian leu'),
    Currency('RSD', 'din', 'Dinar sérvio', 'Serbian dinar'),
    Currency('RUB', '₽', 'Rublo russo', 'Russian ruble'),
    Currency('RWF', 'FRw', 'Franco do Ruanda', 'Rwandan franc'),
    Currency('SAR', 'SR', 'Rial saudita', 'Saudi riyal'),
    Currency(
      'SBD',
      r'SI$',
      'Dólar das Ilhas Salomão',
      'Solomon Islands dollar',
    ),
    Currency('SCR', 'SCR', 'Rupia das Seicheles', 'Seychellois rupee'),
    Currency('SDG', 'LS', 'Libra sudanesa', 'Sudanese pound'),
    Currency('SEK', 'kr', 'Coroa sueca', 'Swedish krona'),
    Currency('SGD', r'S$', 'Dólar de Singapura', 'Singapore dollar'),
    Currency('SHP', '£', 'Libra de Santa Helena', 'Saint Helena pound'),
    Currency('SLE', 'Le', 'Leone da Serra Leoa', 'Sierra Leonean leone'),
    Currency('SOS', 'Sh', 'Xelim somali', 'Somali shilling'),
    Currency('SRD', r'SR$', 'Dólar do Suriname', 'Surinamese dollar'),
    Currency('SSP', 'SS£', 'Libra sul-sudanesa', 'South Sudanese pound'),
    Currency('SYP', 'S£', 'Libra síria', 'Syrian pound'),
    Currency('SZL', 'E', 'Lilangeni de Essuatíni', 'Eswatini lilangeni'),
    Currency('THB', '฿', 'Baht tailandês', 'Thai baht'),
    Currency('TJS', 'SM', 'Somoni do Tajiquistão', 'Tajikistani somoni'),
    Currency('TMT', 'm', 'Manat do Turcomenistão', 'Turkmenistani manat'),
    Currency('TND', 'DT', 'Dinar tunisino', 'Tunisian dinar'),
    Currency('TOP', r'T$', "Pa'anga de Tonga", "Tongan pa'anga"),
    Currency('TRY', '₺', 'Lira turca', 'Turkish lira'),
    Currency(
      'TTD',
      r'TT$',
      'Dólar de Trinidad e Tobago',
      'Trinidad and Tobago dollar',
    ),
    Currency('TWD', r'NT$', 'Novo dólar de Taiwan', 'New Taiwan dollar'),
    Currency('TZS', 'TSh', 'Xelim tanzaniano', 'Tanzanian shilling'),
    Currency('UAH', '₴', 'Hryvnia ucraniana', 'Ukrainian hryvnia'),
    Currency('UGX', 'USh', 'Xelim ugandês', 'Ugandan shilling'),
    Currency('UYU', r'$U', 'Peso uruguaio', 'Uruguayan peso'),
    Currency('UZS', 'som', 'Som do Uzbequistão', 'Uzbekistani som'),
    Currency('VES', 'Bs', 'Bolívar venezuelano', 'Venezuelan bolívar'),
    Currency('VND', '₫', 'Dong vietnamita', 'Vietnamese dong'),
    Currency('VUV', 'VT', 'Vatu de Vanuatu', 'Vanuatu vatu'),
    Currency('WST', r'WS$', 'Tala de Samoa', 'Samoan tala'),
    Currency(
      'XAF',
      'FCFA',
      'Franco CFA da África Central',
      'Central African CFA franc',
    ),
    Currency(
      'XCD',
      r'EC$',
      'Dólar do Caribe Oriental',
      'East Caribbean dollar',
    ),
    Currency('XCG', 'Cg', 'Florim caribenho', 'Caribbean guilder'),
    Currency(
      'XOF',
      'CFA',
      'Franco CFA da África Ocidental',
      'West African CFA franc',
    ),
    Currency('XPF', '₣', 'Franco CFP', 'CFP franc'),
    Currency('YER', 'YER', 'Rial iemenita', 'Yemeni rial'),
    Currency('ZMW', 'ZK', 'Kwacha da Zâmbia', 'Zambian kwacha'),
    Currency('ZWG', 'ZiG', 'Ouro do Zimbábue', 'Zimbabwe gold'),
  ];
}
