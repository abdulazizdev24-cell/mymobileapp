# Civil Engineering Assistant (Starter)

A Flutter starter app with core MVP modules:

- Home dashboard and bottom navigation.
- Concrete mix estimator.
- Civil unit converter.
- Site checklist form.
- AI chat screen scaffold.

## Quick start

1. Install Flutter SDK.
2. From project root:

```bash
flutter pub get
flutter run
```

## Structure

- `lib/main.dart` – app entrypoint + tab navigation.
- `lib/screens/home_screen.dart` – dashboard cards.
- `lib/screens/concrete_calculator_screen.dart` – concrete quantity estimator.
- `lib/screens/unit_converter_screen.dart` – engineering unit conversion.
- `lib/screens/site_checklist_screen.dart` – daily checklist capture.
- `lib/screens/ai_assistant_screen.dart` – AI assistant UI scaffold.
- `lib/services/conversion_service.dart` – reusable unit conversion logic.

## Notes

- AI assistant screen currently uses local placeholder responses.
- Calculators are simplified and intended as a starter, not final design validation.
