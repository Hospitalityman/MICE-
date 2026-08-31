import 'package:hive_flutter/hive_flutter.dart';
import '../models/club_application.dart';

/// 신청서 데이터를 로컬(Hive)에 저장/조회하는 서비스
class ApplicationService {
  static const String boxName = 'club_applications';

  static Future<Box> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box(boxName);
    }
    return await Hive.openBox(boxName);
  }

  static Future<void> submit(ClubApplication application) async {
    final box = await _openBox();
    await box.add(application.toMap());
  }

  static Future<List<ClubApplication>> getAll() async {
    final box = await _openBox();
    return box.values
        .whereType<Map>()
        .map((e) => ClubApplication.fromMap(e))
        .toList()
        .reversed
        .toList();
  }

  static Future<int> count() async {
    final box = await _openBox();
    return box.length;
  }
}
