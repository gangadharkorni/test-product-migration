import 'package:papa_johns/app/core/utils/pj_regex.dart';

enum Country {
  unitedStates('United States', 'US', 'USD', r'$', 10, '#####-####', usaZipCodeRegExp, '(###) ###-####'),
  canada('Canada', 'CA', 'CAD', r'$', 7, 'C#C #C#', canadaZipCodeRegExp, '(###) ###-####');

  const Country(
    this.name,
    this.code,
    this.currencyCode,
    this.currencySymbol,
    this.zipCodeLength,
    this.zipCodeMask,
    this.zipCodeRegex,
    this.maskPhoneNumber,
  );

  final String name;
  final String code;
  final String currencyCode;
  final String currencySymbol;
  final int zipCodeLength;
  final String zipCodeMask;
  final String zipCodeRegex;
  final String maskPhoneNumber;

  static Country getCountryByCode(String code) => switch (code.toUpperCase()) {
    'CA' => Country.canada,
    'US' => Country.unitedStates,
    _ => Country.unitedStates,
  };
}
