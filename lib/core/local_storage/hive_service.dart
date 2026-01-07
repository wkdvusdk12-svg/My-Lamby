import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String userProgressBoxName = 'user_progress';
  static const String sheepBoxName = 'sheep_collection';
  static const String scriptureBoxName = 'scripture_progress';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(userProgressBoxName);
    await Hive.openBox(sheepBoxName);
    await Hive.openBox(scriptureBoxName);
  }

  static Box get userProgressBox => Hive.box(userProgressBoxName);
  static Box get sheepBox => Hive.box(sheepBoxName);
  static Box get scriptureBox => Hive.box(scriptureBoxName);
}
