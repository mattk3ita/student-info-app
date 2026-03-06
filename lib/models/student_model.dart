class StudentModel {

  final String studentName;
  final String favoriteSubject;

  StudentModel({
    required this.studentName,
    required this.favoriteSubject,
  });

  StudentModel copyWith({
    String? studentName,
    String? favoriteSubject,
  }) {
    return StudentModel(
      studentName: studentName ?? this.studentName,
      favoriteSubject: favoriteSubject ?? this.favoriteSubject,
    );
  }
}