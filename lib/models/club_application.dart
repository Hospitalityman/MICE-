class ClubApplication {
  final String name;
  final String studentId;
  final String phone;
  final String department;
  final DateTime submittedAt;

  ClubApplication({
    required this.name,
    required this.studentId,
    required this.phone,
    required this.department,
    required this.submittedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'studentId': studentId,
      'phone': phone,
      'department': department,
      'submittedAt': submittedAt.toIso8601String(),
    };
  }

  factory ClubApplication.fromMap(Map map) {
    return ClubApplication(
      name: map['name']?.toString() ?? '',
      studentId: map['studentId']?.toString() ?? '',
      phone: map['phone']?.toString() ?? '',
      department: map['department']?.toString() ?? '',
      submittedAt: DateTime.tryParse(map['submittedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
