class AppImages {
  AppImages._();

  static const String background = 'assets/images/background_image.png';
  static const String successDialogIcon = 'assets/images/gift_box.png';
  //______________________________
  //  Avatars:
  static const String avatar1 = 'assets/avatars/avatar1.png';
  static const String avatar2 = 'assets/avatars/avatar2.png';
  static const String avatar3 = 'assets/avatars/avatar3.png';
  static const String avatar4 = 'assets/avatars/avatar4.png';
  static const String avatar5 = 'assets/avatars/avatar5.png';
  static const String avatar6 = 'assets/avatars/avatar6.png';

  static const List<String> avatarCodes = [
    'Avatar_1',
    'Avatar_2',
    'Avatar_3',
    'Avatar_4',
    'Avatar_5',
    'Avatar_6',
  ];
  static String getAvatarPath(String code) {
    switch (code) {
      case 'Avatar_1':
        return avatar1;
      case 'Avatar_2':
        return avatar2;
      case 'Avatar_3':
        return avatar3;
      case 'Avatar_4':
        return avatar4;
      case 'Avatar_5':
        return avatar5;
      case 'Avatar_6':
        return avatar6;
      default:
        return avatar1; // صورة افتراضية في حال الخطأ
    }
  }
}
