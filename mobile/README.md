# FitDNA AI Coach Web

This Flutter app is configured for Android, iOS, and Flutter Web. The web target includes a premium loading preview in `web/index.html` and builds to `build/web` for Vercel hosting.

## Local web run
```bash
flutter config --enable-web
flutter pub get
flutter run -d chrome
```

## Production web build
```bash
flutter build web --release
```

## Vercel
The repository root `vercel.json` runs `mobile/scripts/vercel_build.sh`, installs Flutter if needed, builds the web bundle, serves `mobile/build/web`, and rewrites routes to `index.html` for Flutter navigation.
