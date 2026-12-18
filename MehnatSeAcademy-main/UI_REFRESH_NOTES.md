# Mehnat Se UI refresh

## What changed
- Applied the supplied Figma brand palette: violet `#625CEB`, yellow `#FFC52B`,
  soft background `#F5F5FB`, and the Figma text/border colors.
- Added a shared Material 3 light/dark theme (`lib/core/AppTheme.dart`).
  The app follows the device theme automatically.
- Rebuilt the existing home page with a responsive hero, clear calls to action,
  trust highlights, and consistent section hierarchy.
- Kept the existing course API widget, navigation, course filters, exam categories,
  and footer in place.
- Updated login/register accent colors and the narrow-screen course purchase card.
- Added the original Figma SVG design reference pack under `design_reference/`.

## Important
This is a UI-focused integration. Existing backend/API and LiveKit/Razorpay flows
were intentionally not rewritten. Some of the supplied 18-screen Figma artboards
represent screens for features that are not present as separate routes in the
uploaded Flutter project; they are included as design references rather than
being replaced with mock screens.

## Run locally
1. Extract this ZIP.
2. Open the `mehnatsee` folder in VS Code / Android Studio.
3. Run `flutter pub get`.
4. Run `flutter run` (or select Chrome / Android / iOS from the IDE).

The build could not be executed in this workspace because the Flutter SDK is not
installed here. Please run `flutter analyze` and test your target platforms locally.
