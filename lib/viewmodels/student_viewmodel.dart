import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentViewModel extends ChangeNotifier {

  StudentModel _student =
      StudentModel(studentName: "Mpho", favoriteSubject: "TPG316C");

  final List<String> _subjects = [
    "TPG316C",
    "SOD316C",
    "CMN316C",
    "ITS316C"
  ];

  int _subjectIndex = 0;

  String get studentName => _student.studentName;
  String get favoriteSubject => _student.favoriteSubject;

  void changeSubject() {
    _subjectIndex = (_subjectIndex + 1) % _subjects.length;

    _student = _student.copyWith(
      favoriteSubject: _subjects[_subjectIndex],
    );

    notifyListeners();
  }
}