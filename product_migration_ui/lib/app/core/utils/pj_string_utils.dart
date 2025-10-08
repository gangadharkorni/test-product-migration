extension StringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNotNullNorEmpty => this != null && this!.isNotEmpty;

  String get removeBlankSpaces {
    if (this == null) {
      return '';
    }
    return this!.replaceAll(' ', '');
  }

  String get removedMonetarySymbol {
    if (this == null) {
      return '';
    }
    return this!.replaceAll(r'$', '');
  }
}

extension StringExt on String {
  String getLastNCharacters(int n) => length >= n ? substring(length - n) : this;

  String capitalizeFirstLetter() {
    if (isEmpty) {
      return this;
    }

    if (length == 1) {
      return toUpperCase();
    }

    final firstLetter = this[0].toUpperCase();
    final restOfTheWord = substring(1).toLowerCase();
    return '$firstLetter$restOfTheWord';
  }

  String capitalized() {
    if (isEmpty) {
      return this;
    }
    return split(' ').map((word) => word.capitalizeFirstLetter()).join(' ');
  }

  String format(List<String> args, {String placeholderTemplate = '%@'}) {
    final pattern = RegExp(placeholderTemplate);
    if (pattern.allMatches(this).length != args.length) {
      return this;
    }
    var formattedString = this;
    for (final arg in args) {
      formattedString = formattedString.replaceFirst(pattern, arg);
    }
    return formattedString;
  }
}
