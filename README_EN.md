
# StudentManager – Student Management Mobile Application

[![Flutter](https://img.shields.io/badge/Flutter-3.22+-blue)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.4+-skyblue)](https://dart.dev)

> Mobile application for recording, viewing, editing, and deleting student records.  
> Developed as part of the **IBM – Flutter and Dart** course on Coursera.

![Certificate](screenshots/Completion.png)  
*IBM & Coursera – Flutter and Dart: Developing iOS, Android, and Mobile Apps*

---

## Table of Contents

1. [Overview](#overview)  
2. [Methodological Value](#methodological-value)  
3. [Main Features](#main-features)  
4. [Data Model](#data-model)  
5. [Technical Stack](#technical-stack)  
6. [Screenshots](#screenshots)  
7. [Installation](#installation)  
8. [License](#license)  
9. [Certification](#certification)  
10. [Author](#author)

---

## Overview

**StudentManager** is a mobile student database management application.  
It allows you to:

- structure information by **identity** and **academic path**
- store data **locally** (offline)
- view, add, edit, and delete student records

The application is suitable for small schools, trainers, or anyone needing a portable, offline student database.

---

## Methodological Value

| Component | Implementation |
|-----------|----------------|
| Data structure | `Student` model with type validation |
| Validation | Input validation and typed parsing (`int.parse`) |
| Persistence | `LocalStorage` with JSON serialization (`toJson` / `fromJson`) |
| UI Reactivity | `ChangeNotifier` + `Provider` + `Consumer` |
| Full CRUD | Create, Read, Update, Delete |

---

## Main Features

- ✅ Add student (first name, last name, age, major)
- ✅ Edit existing student
- ✅ Delete student
- ✅ View complete student list
- ✅ Persistent local storage (works offline)
- ✅ Field validation (numeric age)

---

## Data Model

```
Student {
  id: int
  firstName: String
  lastName: String
  age: int
  major: String
}
```

The model includes `toJson()` and `fromJson()` for persistence.

---

## Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: Provider + ChangeNotifier
- **Local Storage**: `localstorage` (JSON)
- **Architecture**: Feature-based organization  
  (`student_model.dart`, `student_provider.dart`, `home_screen.dart`, `edit_student_screen.dart`)

---

## Screenshots

| Screen | Description |
|--------|-------------|
| ![Student list](screenshots/student-list.png) | Main view with all students |
| ![Add student](screenshots/student-add.png) | Add form |
| ![Edit student](screenshots/student-edit.png) | Pre-filled edit form |
| ![Delete](screenshots/student-delete.png) | Delete via icon |
| ![Local storage](screenshots/local-storage.png) | JSON persisted data |

> Image files must be placed in the `screenshots/` folder at the root of the project.

---

## Installation

### Prerequisites

- Flutter SDK ≥ 3.22  
- Dart ≥ 3.4  
- Android Studio / Xcode / VS Code  
- Simulator or physical device

### Commands

```bash
git clone https://github.com/Wayenia/student_manager.git
cd student_manager
flutter pub get
flutter run
```

---

## License

Distributed under the MIT License. See the `LICENSE` file.

---

## Certification

This project was developed as part of the course:

**IBM – Flutter and Dart: Developing iOS, Android, and Mobile Apps**  
on the **Coursera** platform.

![Certificate](screenshots/Completion.png)

🔗 [Verify certificate](https://coursera.org/verify/4GVQBZOXU91G)

---

## Author

**Souleymane Sebgo**  
Mobile Developer

- 🔗 [LinkedIn](https://www.linkedin.com/in/souleymane-sebgo-055906244)
- 🐙 [GitHub](https://github.com/Wayenia)
```

---

## 📁 Structure des fichiers recommandée

```
student_manager/
├── screenshots/
│   ├── Completion.png
│   ├── student-list.png
│   ├── student-add.png
│   ├── student-edit.png
│   ├── student-delete.png
│   └── local-storage.png
├── lib/
│   ├── main.dart
│   ├── home_screen.dart
│   ├── edit_student_screen.dart
│   ├── student_model.dart
│   └── student_provider.dart
├── README.md
├── README_FR.md
└── README_EN.md
```

---

## ⚠️ Corrections nécessaires dans ton code

J'ai identifié quelques bugs dans ton code actuel :

| Fichier | Problème | Correction suggérée |
|---------|----------|---------------------|
| `student_provider.dart` | `storage` non défini | Ajouter `final LocalStorage storage;` dans le constructeur |
| `student_provider.dart` | `_loadStudentsFromStorage()` jamais appelée | Appeler dans le constructeur |
| `edit_student_screen.dart` | Logique inversée dans `_saveStudent` | Changer `if(widget.student != null)` pour `addStudent` et `else` pour `updateStudent` |
| `main.dart` | Provider mal configuré | Décommenter `create: (_) => StudentProvider(storage: localStorage)` |

Voici la version corrigée de `student_provider.dart` :

```dart
import 'dart:convert';
import 'package:course_test/student_model.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class StudentProvider with ChangeNotifier {
  final LocalStorage storage;
  List<Student> _students = [];

  List<Student> get students => _students;

  StudentProvider(this.storage) {
    _loadStudentsFromStorage();
  }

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
          .map((item) => Student.fromJson(item as Map<String, dynamic>)));
      notifyListeners();
    }
  }

  void _saveToStorage() {
    storage.setItem('students',
        jsonEncode(_students.map((student) => student.toJson()).toList()));
  }
}
```

Et la correction dans `edit_student_screen.dart` pour `_saveStudent` :

```dart
void _saveStudent(BuildContext context) {
  final student = Student(
    id: widget.student?.id ?? DateTime.now().millisecondsSinceEpoch,
    firstName: _firstNameController.text,
    lastName: _lastNameController.text,
    age: int.parse(_ageController.text),
    major: _majorController.text,
  );

  if (widget.student == null) {
    // Mode ajout
    Provider.of<StudentProvider>(context, listen: false).addStudent(student);
  } else {
    // Mode modification
    Provider.of<StudentProvider>(context, listen: false).updateStudent(student);
  }
  Navigator.pop(context);
}
```

---

✅ Documentation complète générée pour **StudentManager** !