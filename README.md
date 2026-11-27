# Aniket Darje — Portfolio (Flutter Web + Firebase)

Single-page developer portfolio with dark/light themes, built with Flutter Web,
GetX (MVC) and Firebase (Hosting + Cloud Firestore for the contact form).

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

## Project structure

```
lib/
├── main.dart                     # bootstrap: Firebase init → bindings → App
├── app.dart                      # GetMaterialApp + light/dark themes
├── firebase_options.dart         # PLACEHOLDER — replaced by `flutterfire configure`
├── bindings/general_bindings.dart# registers all GetX controllers
├── services/firebase/            # FirebaseConfig (on/off switch) + FirebaseService (init)
├── commons/                      # shared, reusable pieces
│   ├── controller/theme_controller.dart
│   └── widgets/{animations,buttons,cards,chips,images,inputs,layout,misc,texts}
├── utils/
│   ├── constants/  colors.dart · sizes.dart · text_strings.dart · image_strings.dart · enums.dart
│   ├── theme/      theme.dart + custom_themes/ (text, buttons, inputs, color extension)
│   └── helpers/    context_extensions.dart · url_helper.dart · validators.dart
└── features/<feature>/           # one folder per page section
    ├── models/      data classes
    ├── data/        static content  ← edit your portfolio text here
    ├── controller/  GetX controllers (projects filter, contact form, navigation)
    ├── services/    data layer (contact → Firestore)
    └── screens/     section widget + screens/widgets/ for its components
```

Features: `home` (shell, nav bar, drawer, footer), `hero`, `about`, `experience`,
`projects`, `skills`, `achievements`, `education`, `learning`, `contact`.

## Editing content

| What | Where |
|---|---|
| Name, email, phone, LinkedIn/GitHub/resume links | `lib/utils/constants/text_strings.dart` (empty link = hidden) |
| Profile photo | put `assets/images/profile.png`, set `MyImages.hasProfilePhoto = true` |
| Projects / experience / skills / … | `lib/features/<feature>/data/*.dart` |
| Project cover images | `assets/images/projects/` (SVG or PNG/JPG; update `image_strings.dart`) |
| Colours / typography | `utils/constants/colors.dart`, `utils/theme/custom_themes/text_theme.dart` |

## Firebase (project `myportfolio-84a57`)

Already wired: `lib/firebase_options.dart` (web config), `.firebaserc`,
`firebase.json` (Hosting → `build/web`), `firestore.rules`.
Analytics is on (`FirebaseConfig.analyticsEnabled`) and logs
`project_view`, `contact_message_sent`, `contact_message_failed`.

One-time setup:
1. Firebase console → **Firestore Database → Create database** (production mode).
2. `firebase login` with the Google account that owns the project.
3. Create the custom Hosting site (once): `firebase hosting:sites:create aniketdarje`
   — the site is served at https://aniketdarje.web.app (`"site"` in firebase.json).

Deploy (always use the script — it cache-busts the build so visitors get the
new version immediately):
```bash
./scripts/deploy.sh            # site only
./scripts/deploy.sh --rules    # site + Firestore rules
```
Hosting sends `Cache-Control: no-cache` for every file (browsers revalidate
with ETags, so unchanged files are a quick 304), and each deploy gets fresh
URLs: `main.dart.js?v=<hash>`, `flutter_bootstrap.js?v=<hash>` and
`v/<hash>/assets/…` for fonts & images (set via `assetBase` in
`web/flutter_bootstrap.js`). `./scripts/deploy.sh --dry-run` builds without
deploying.

Contact messages land in the `contact_messages` collection (create-only from
the site; read them in the console). If Firebase is unreachable, the form
falls back to opening the visitor's email app.
