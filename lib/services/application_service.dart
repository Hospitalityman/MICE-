import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/club_application.dart';

/// 신청서 데이터를 Firebase Firestore 클라우드에 저장/조회하는 서비스
///
/// 컬렉션: `applications`
/// 문서 필드: name, studentId, phone, department, submittedAt(Timestamp)
class ApplicationService {
  static const String collectionName = 'applications';

  static CollectionReference<Map<String, dynamic>> get _collection =>
      FirebaseFirestore.instance.collection(collectionName);

  /// 신청서 제출 (Firestore에 저장)
  static Future<void> submit(ClubApplication application) async {
    await _collection.add({
      'name': application.name,
      'studentId': application.studentId,
      'phone': application.phone,
      'department': application.department,
      // Firestore Timestamp 사용 (서버 시간 기준)
      'submittedAt': Timestamp.fromDate(application.submittedAt),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// 전체 지원자 목록 조회 (관리자 화면용)
  /// 복합 인덱스가 필요 없도록 orderBy 없이 단순 조회 후 메모리에서 정렬
  static Future<List<ClubApplication>> getAll() async {
    try {
      final snapshot = await _collection.get();
      final list = snapshot.docs.map((doc) {
        final data = doc.data();
        return ClubApplication.fromMap(_normalize(data));
      }).toList();

      // 최신 제출 순으로 메모리에서 정렬 (인덱스 필요 없음)
      list.sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
      return list;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to load applications: $e');
      }
      rethrow;
    }
  }

  /// 전체 지원자 수 조회
  static Future<int> count() async {
    final snapshot = await _collection.count().get();
    return snapshot.count ?? 0;
  }

  /// Firestore Timestamp를 문자열(ISO8601)로 안전하게 변환
  static Map<String, dynamic> _normalize(Map<String, dynamic> data) {
    final map = Map<String, dynamic>.from(data);
    final submittedAt = map['submittedAt'];
    if (submittedAt is Timestamp) {
      map['submittedAt'] = submittedAt.toDate().toIso8601String();
    }
    return map;
  }
}
