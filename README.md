# Smart Recu

Flutter application for recuperator (heat recovery ventilation unit) control.

## Lab 1

Interactive input field that changes the UI:

- `15` / `-10` - adds the number to the fan speed (0-100 %)
- `Avada Kedavra` - switches the recuperator off
- anything else - validation error

## Run

```bash
flutter create . --platforms=android,ios
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```
