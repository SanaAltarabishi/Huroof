extension NumExtensions on num {
  // Clamp between 0 and 1
  double get asProgress => clamp(0.0, 1.0).toDouble();

  // Percentage
  String get asPercentage => '${(this * 100).toInt()}%';
}
