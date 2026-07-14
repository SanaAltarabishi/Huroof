extension StringValidationExtensions on String? {
  String? validateEmail(String errorMessage) {
    if (this == null || this!.trim().isEmpty) {
      return errorMessage;
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+$',
    );

    if (!emailRegex.hasMatch(this!.trim())) {
      return errorMessage;
    }

    return null;
  }

  //_________________________________________________________
  String? validatePassword(
    String emptyErrorMessage,
    String formatErrorMessage,
  ) {
    if (this == null || this!.isEmpty) {
      return emptyErrorMessage;
    }

    // شرط: 8 أحرف على الأقل، حرف كبير، حرف صغير، ورقم واحد
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d).{8,}$');

    if (!passwordRegex.hasMatch(this!)) {
      return formatErrorMessage;
    }

    return null;
  }

  //________________________________________________________
  String? validateConfirmPassword(
    String originalPassword,
    String errorMatchMessage,
    String errorMessage,
  ) {
    if (this == null || this!.isEmpty) {
      return errorMessage;
    }

    if (this!.trim() != originalPassword.trim()) {
      return errorMatchMessage;
    }

    return null;
  }
}
