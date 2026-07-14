import '../../domain/entities/parent.dart';

enum AuthEntryDestination {
  addChild, // ما عنده أطفال
  //  remedialBoard, // طفل وحيد — مباشرة
  // لغينا هي الحالة لانوا بكل الاحوال لازم يعمل اختبار بعدين يفوت ابنه
  parentalGate, // أكثر من طفل — تحدي أولاً بعدين يختار طفل من الأطفال
}

AuthEntryDestination resolveAuthEntryDestination(Parent parent) {
  if (parent.children.isEmpty) {
    return AuthEntryDestination.addChild;
  }
  // if (parent.children.length == 1) {
  //   return AuthEntryDestination.remedialBoard;
  // }
  return AuthEntryDestination.parentalGate;
}
