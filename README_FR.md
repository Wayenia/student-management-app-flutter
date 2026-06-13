
# StudentManager – Application mobile de gestion des étudiants

[![Flutter](https://img.shields.io/badge/Flutter-3.22+-blue)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.4+-skyblue)](https://dart.dev)

> Application mobile permettant d'enregistrer, consulter, modifier et supprimer des fiches étudiants.  
> Réalisée dans le cadre de la formation **IBM – Flutter and Dart** sur Coursera.

![Certificat](screenshots/Completion.png)  
*IBM & Coursera – Flutter and Dart : Développement d'apps iOS, Android et mobiles*

---

## 📑 Table des matières

1. [Aperçu général](#aperçu-général)  
2. [Valeur méthodologique](#valeur-méthodologique)  
3. [Fonctionnalités principales](#fonctionnalités-principales)  
4. [Modèle de données](#modèle-de-données)  
5. [Stack technique](#stack-technique)  
6. [Captures d'écran](#captures-décran)  
7. [Installation](#installation)  
8. [Licence](#licence)  
9. [Certification](#certification)  
10. [Auteur](#auteur)

---

## 📌 Aperçu général

**StudentManager** est une application mobile de gestion de base d'étudiants.  
Elle permet de :

- structurer les informations par **identité** et **parcours académique**
- stocker les données **localement** (hors ligne)
- visualiser, ajouter, modifier et supprimer des fiches étudiants

L'application convient aux petites écoles, aux formateurs ou à toute personne ayant besoin d'une base d'étudiants portable et hors ligne.

---

## 🧠 Valeur méthodologique

| Composant | Implémentation |
|-----------|----------------|
| Structure des données | Modèle `Student` avec validation des types |
| Validation | Contrôle des entrées et parsing typé (`int.parse`) |
| Persistance | `LocalStorage` avec sérialisation JSON (`toJson` / `fromJson`) |
| Réactivité UI | `ChangeNotifier` + `Provider` + `Consumer` |
| CRUD complet | Create, Read, Update, Delete |

---

## 🧩 Fonctionnalités principales

- ✅ Ajout d'un étudiant (prénom, nom, âge, filière)
- ✅ Modification d'un étudiant existant
- ✅ Suppression d'un étudiant
- ✅ Consultation de la liste complète
- ✅ Stockage persistant local (fonctionne sans connexion internet)
- ✅ Validation des champs (âge numérique)

---

## 🗂️ Modèle de données

```
Student {
  id: int
  firstName: String
  lastName: String
  age: int
  major: String
}
```

Le modèle inclut `toJson()` et `fromJson()` pour la persistance.

---

## 🛠️ Stack technique

- **Framework** : Flutter (Dart)
- **État** : Provider + ChangeNotifier
- **Stockage local** : `localstorage` (JSON)
- **Architecture** : par fonctionnalité  
  (`student_model.dart`, `student_provider.dart`, `home_screen.dart`, `edit_student_screen.dart`)

---

## 📱 Captures d'écran

| Écran | Description |
|-------|-------------|
| ![Liste des étudiants](screenshots/student-list.png) | Vue principale avec tous les étudiants |
| ![Ajout d'un étudiant](screenshots/student-add.png) | Formulaire d'ajout |
| ![Modification d'un étudiant](screenshots/student-edit.png) | Formulaire de modification pré-rempli |
| ![Suppression](screenshots/student-delete.png) | Suppression via icône |
| ![Stockage local](screenshots/local-storage.png) | Données persistées en JSON |

> Les fichiers image doivent être placés dans le dossier `screenshots/` à la racine du projet.

---

## 🚀 Installation

### Prérequis

- Flutter SDK ≥ 3.22  
- Dart ≥ 3.4  
- Android Studio / Xcode / VS Code  
- Simulateur ou appareil physique

### Commandes

```bash
git clone https://github.com/Wayenia/student_manager.git
cd student_manager
flutter pub get
flutter run
```

---

## 📄 Licence

Distribué sous licence MIT. Voir le fichier `LICENSE`.

---

## 🎓 Certification

Ce projet a été développé dans le cadre du cours :

**IBM – Flutter and Dart: Developing iOS, Android, and Mobile Apps**  
sur la plateforme **Coursera**.

![Certificat](screenshots/Completion.png)

🔗 [Vérifier le certificat](https://coursera.org/verify/4GVQBZOXU91G)

---

## 👨‍💻 Auteur

**Souleymane Sebgo**  
Développeur mobile

- 🔗 [LinkedIn](https://www.linkedin.com/in/souleymane-sebgo-055906244)
- 🐙 [GitHub](https://github.com/Wayenia)