import 'package:kids_app/features/remedial_board/data/datasources/remedial_board_data_source.dart';

import '../models/task_model.dart';

class RemedialBoardMockDataSource implements RemedialBoardDataSource {
  static final List<Map<String, dynamic>> _mockTasks = [
    {
      "task_id": "task_01",
      "task_title": "صندوق الأصوات",
      "task_description": "استمع جيداً للأصوات واكتشف الحرف المختبئ",
      "task_type": "sound_box",
      "tag_text": "وعي صوتي",
      "bg_color": "0xFFFEE194",
      "is_locked": false,
    },
    {
      "task_id": "task_02",
      "task_title": "المس الحرف واكتبه",
      "task_description": "تتبع الحروف بأصابعك لتشعر بشكلها السحري",
      "task_type": "trace",
      "tag_text": "تتبع حسي",
      "bg_color": "0xFFE0E0FF",
      "is_locked": false,
    },
    {
      "task_id": "task_03",
      "task_title": "صياد الكلمات الشبيهة",
      "task_description": "ابحث عن الكلمات التي تشبه بعضها في الصور",
      "task_type": "search",
      "tag_text": "تمثيل بصري",
      "bg_color": "0xFFD0DFCA",
      "is_locked": false,
    },
    {
      "task_id": "task_04",
      "task_title": "فهم القصة السحرية",
      "task_description": "اقرأ واستمع للقصة القصيرة وحل اللغز",
      "task_type": "story",
      "tag_text": "فهم قرائي",
      "bg_color": "0xFFFFDAD6",
      "is_locked": true,
    },
  ];
  @override
  Future<List<TaskModel>> getTasks(String childId) async {
    await Future.delayed(const Duration(milliseconds: 600));

    return _mockTasks.map(TaskModel.fromJson).toList();
  }
}
