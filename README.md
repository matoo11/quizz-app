# Quizz App

A true or false quiz app made with Flutter.
Pick a category, answer 10 questions, then see your score.

## Categories

| Category  | Questions |
|-----------|-----------|
| History   | 10        |
| Science   | 10        |
| Math      | 10        |
| Geography | 10        |
| Sports    | 10        |

## How to run

You need [Flutter](https://docs.flutter.dev/get-started/install) installed (made with Flutter 3.47).
Check it works with:

```
flutter doctor
```

Then clone the repo and get the packages:

```
git clone https://learn.reboot01.com/git/alimahdi/quizz-app.git
cd quizz-app
flutter pub get
```

### Windows

The `windows` folder is already in the repo, so just run:

```
flutter run -d windows
```

### Other devices (Android, iOS, web, macOS, Linux)

Only the Windows folder is in the repo to keep it small.
To add the folder for your device, run this once inside the project:

```
flutter create --platforms=android,ios,web,macos,linux .
```

Don't forget the `.` at the end. It only adds the missing folders, it does not change the code in `lib`.

Then run it on the device you want:

| Device | Command |
|--------|---------|
| Android emulator or phone | open the emulator or plug in the phone, then `flutter run` |
| iPhone or iOS simulator (Mac only) | open the simulator or plug in the phone, then `flutter run` |
| Chrome | `flutter run -d chrome` |
| macOS (Mac only) | `flutter run -d macos` |
| Linux | `flutter run -d linux` |

To see all the devices you have, run `flutter devices`, then use the id with `flutter run -d <id>`.
If more than one device is open, `flutter run` will ask you to pick one.

While the app is running, press `r` in the terminal for hot reload and `q` to quit.

## Project files

```
lib/
  main.dart             starts the app
  data.dart             all categories and questions
  categories_page.dart  grid of categories (main page)
  detailed_view.dart    the question page (DetailedView route)
  score_view.dart       the score page
  models/
    Question.dart
    Category.dart
assets/                 category pictures
```

## Audit

### Functional

- **Does the app run without crashing?**
  Run it with the commands above.

- **Does the app change states as it is being used, i.e. is it stateful?**
  `DetailedView` is a `StatefulWidget`. The question number, the button colors and the score change while you play.

- **Are there a minimum of 5 distinct categories present within the app?**
  Yes, History, Science, Math, Geography and Sports.

- **Are there at least 10 questions to each category?**
  Yes, every category has 10 questions. You can see them in `lib/data.dart`.

- **Are there at least 10 questions in a quiz?**
  Yes, the question page shows "Question 1 of 10" up to "Question 10 of 10".

- **Are the categories named appropriately and accompanied by relevant images?**
  Yes, every category has its own name and picture on the main page.

- **Does selecting a category switch from the first route to a second route called `DetailedView`?**
  Yes, tapping a category opens the `DetailedView` route (see `lib/categories_page.dart` and `lib/detailed_view.dart`).

- **Does the page containing questions display the text of the question, an image related to the selected category, and buttons for selecting either `true/false` as the answer?**
  Yes, the page shows the category picture, the question and the True and False buttons.

- **Does selecting one of the `true/false` buttons allow the user to answer the question and proceed to the next question or the score view if all questions have been answered?**
  Yes, after you answer it goes to the next question after 1 second. After the last question it opens the score page.

- **Is there a feature in the app that provides feedback on whether the user's answer to the question is correct or incorrect after pressing the `true/false` buttons?**
  Yes, the right answer turns green and a wrong pick turns red, and the page shows "Correct!" or "Wrong!".

- **Does the final page of the quiz correctly display the user's `score` and provide a `button` to return to the main page?**
  Yes, the score page shows the score, the number of correct and wrong answers, and a "BACK TO MAIN SCREEN" button.

### Bonus

The bonus features are not done in this version.

- Specific images for each question: no
- Timer for each question: no
- Question skipped and counted wrong when the time runs out: no
- Shuffled questions: no
- Easy, medium and hard levels: no
- Leaderboard: no
