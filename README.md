# Exam Schedule (Распоред за испити)

## What it does

**Home screen (exam list)**
- AppBar title: `Распоред за испити - 225104`
- Shows 12 hardcoded exams, sorted chronologically by date
- Each exam is a `Card` with the subject name, date, time and rooms, each with a relevant icon
- Past exams are shown in grey, upcoming exams in the theme color
- A badge at the bottom shows the total number of exams

**Detail screen**
- Opens when a card is tapped
- Shows all details of the exam (subject, date, time, rooms)
- Shows the time remaining until the exam in the format `X дена, Y часа`
- If the exam has already passed, it shows `Испитот веќе е одржан`

---

## Requirements

This is a pure Flutter/Dart project. There are no extra dependencies in `pubspec.yaml`.

| Requirement | Notes |
|---|---|
| Flutter SDK | Version 3.7 or newer (the `Badge` widget needs it). Dart is bundled with Flutter |
| IDE | VS Code with the Flutter extension, or Android Studio with the Flutter and Dart plugins |
| A target to run on | One of the options below |

**Run targets (pick one):**
- **Android emulator or phone**: Android Studio with Android SDK and Command-line Tools
- **Windows desktop**: Visual Studio with the "Desktop development with C++" workload
- **Chrome (web)**: just Google Chrome, usually the easiest option

Run `flutter doctor` to check that your setup is complete.

---

## How to run

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Make sure `flutter --version` works in a new terminal window
3. Open the project folder in VS Code or Android Studio
4. Get the dependencies:
   ```
   flutter pub get
   ```
5. Run the app:
   ```
   flutter run
   ```
   or pick a specific target:
   ```
   flutter run -d chrome
   flutter run -d windows
   ```

**Troubleshooting**
- If you see a CMake cache error after moving or renaming the project folder: run `flutter clean`, then `flutter pub get`, then run again.
- If `flutter` is not recognized: the `flutter\bin` folder is not in your PATH. Add it and open a new terminal.

---

## What it uses

- **Flutter** (Material 3, `useMaterial3: true`)
- **Dart** language features: named and `required` parameters, `const` constructors, getters, list spread and `sort`
- **Widgets:** `Scaffold`, `AppBar`, `ListView.builder`, `Card`, `InkWell`, `Badge`, `Icon`, `Row`, `Column`, `Divider`
- **Navigation:** `Navigator.push` with `MaterialPageRoute`
- **State:** `StatelessWidget` only, because the data is static
- **Data:** a hardcoded list of exams (no backend, no database)

---

## Architecture

The code is split by responsibility into `data`, `models`, `screens` and `widgets`.

```
lib/
├── main.dart                                              
point, MaterialApp and theme
├── data/
│   └── exams_data.dart                       
list of Exam objects
├── models/
│   └── exam.dart                              
and formatting logic
├── screens/
│   ├── exam_list_screen.dart                
sorted list and badge
│   └── exam_detail_screen.dart               
with countdown
└── widgets/
    └── exam_card.dart            
```

**Data flow**

```
exams_data.dart  ->  ExamListScreen  ->  ExamCard (tap)  ->  ExamDetailScreen
   (List<Exam>)      sorts by date       shows one exam       shows details
                     shows badge                              and time left
```

**The `Exam` model** (`models/exam.dart`)

| Field | Type |
|---|---|
| `subjectName` | `String` |
| `dateTime` | `DateTime` |
| `rooms` | `List<String>` |

The model also contains the small pieces of logic that the UI uses:
- `isPast`: true if the exam date is before now (drives the grey or colored styling)
- `formattedDate` and `formattedTime`: `dd.MM.yyyy` and `HH:mm`
- `roomsText`: rooms joined with commas
- `timeRemaining`: difference between now and the exam, formatted as `X дена, Y часа`

**Design decisions**
- The `Exam` constructor uses named parameters, as required.
- `ExamCard` is a separate widget in `widgets/` so the list screen stays short and the card can be reused.
- The list is copied and sorted inside `ExamListScreen`, so the original data list is never mutated.
- Formatting is done with plain Dart (no `intl` package), so there are no extra dependencies.

---

## Screenshot of the app
<p align="center">
<img src="Screenshots\Screenshot 2026-12-10 100554.png" width="300">
<img src="Screenshots\Screenshot 2026-12-10 101000.png" width="300">
<img src="Screenshots\Screenshot 2026-12-10 101031.png" width="300">
</p>