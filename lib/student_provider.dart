import 'dart:convert';

import 'package:course_test/student_model.dart';
import 'package:flutter/material.dart';

class StudentProvider with ChangeNotifier {
  List<Student> _students = [];

  List<Student> get students => _students;

void addStudent(Student student) {
    _students.add(student);
    _saveToStorage();
    notifyListeners();
  }

  void deleteStudent(int id) {
    _students.removeWhere((element) => element.id == id);
    _saveToStorage();
    notifyListeners();
  }

  void updateStudent(Student student) {
    var index = _students.indexWhere((element) => element.id == student.id);
    if (index != -1) {
      _students[index] = student;
      _saveToStorage();
      notifyListeners();
    }
  }

void _loadStudentsFromStorage() async {
    var data = storage.getItem('students');
    if (data != null) {
      _students = List<Student>.from((jsonDecode(data) as List)
          .map((item) => Student.fromMap(item as Map<String, dynamic>)));
      notifyListeners();
    }
  }

    void _saveToStorage() {
    storage.setItem('students',
        jsonEncode(_students.map((student) => student.toMap()).toList()));
  }


}
