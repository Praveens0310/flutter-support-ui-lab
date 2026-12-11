# Flutter Support UI Lab

A small Flutter (Dart) support-ticket UI built as a local learning lab by
Praveen Saxena — list, live search and detail screens using Material 3
widgets (`SearchBar`, `ListView.builder`, `Card`/`ListTile`, `Chip`,
`FilledButton`, `Navigator` routing), mirroring the ticket/support flows in
his Figma design work.

**Honest status:** local lab project, not published to any app store and not
a production app. Sample ticket data is hard-coded in `lib/main.dart`.

## Run / verify

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Widget tests in `test/widget_test.dart` cover search filtering, list
rendering and navigation to the detail screen.
