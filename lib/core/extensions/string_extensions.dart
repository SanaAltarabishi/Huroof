extension StringExtensions on String {
  // Arabic specific
  bool get isArabic => RegExp(r'[\u0600-\u06FF]').hasMatch(this);
  String get withoutTashkeel =>
      replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '');
  List<String> get arabicChars => split('');

  // Validation
  bool get isValidEmail =>
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
          .hasMatch(this);
  bool get isValidPassword => length >= 8;
  bool get isNotEmpty => trim().isNotEmpty;
}
