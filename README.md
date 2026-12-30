# InternCircle Project 10 — News Reader with JSON Data

A Flutter news-reader learning app built around the Project 10 learner guide.

## Included requirements
- Eight sample articles stored as a JSON string in the app.
- `Article` model with `fromJson` and `parseArticles`.
- `ListView.builder` list with image, title, summary and date.
- Article detail page with navigation and matching Hero image transition.
- Favourite heart toggle and All / Favourites filter.
- Pull-to-refresh using `RefreshIndicator` and a simulated delay.
- JSON parsing protected by `try` / `catch` and a retry error state.
- Placeholder image UI if an image URL fails.
- Share-style action is UI-only.

All article text is original sample content for this learning exercise, not copied real news.

## Run in DartPad
1. Open https://dartpad.dev/
2. Select Flutter.
3. In the Explorer, open `lib/main.dart`.
4. Replace its contents with the code from this file.
5. Press Run. No extra package is required.
6. Once it runs, use DartPad's Share option to create your public demo link.

## Run locally
Install Flutter and Chrome, then run:
```bash
flutter pub get
flutter run -d chrome
```

## GitHub
Upload the complete folder, keeping `lib/main.dart`, `pubspec.yaml` and `README.md` in the repository.

## Suggested tests
1. Confirm that at least eight articles appear.
2. Tap an article and confirm the detail page opens with a Hero transition.
3. Tap the heart on an article and check Saved filter.
4. Pull down on the list and confirm the refresh message.
5. Temporarily alter the JSON to invalid syntax to inspect the error state, then restore it.

## Notes
The app uses sample article content and image URLs. It does not fetch or publish real news.
