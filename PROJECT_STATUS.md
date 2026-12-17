# PROJECT_STATUS.md

Current development status of the Expense Tracker project. See `AGENTS.md` for the full requirements.

## Last updated

2026-12-17 — Auth screens (UI only) created; brand color palette applied.

## Completed features

- Project requirements saved in `AGENTS.md`.
- Feature-based folder structure created under `lib/features` (auth, dashboard, expense, history, settings — each with `model`, `controller`, `view`) and `lib/common` (`widgets`, `services`, `utils`, `constants`, `theme`, `providers`).
- Shared app colors (`lib/common/constants/app_colors.dart`), light/dark themes (`lib/common/theme/app_theme.dart`), and form validators (`lib/common/utils/validators.dart`).
- Brand color palette (`#C9FDF2`, `#B3EBF2`, `#B6F2D1`, `#85D1DB`) saved in `AGENTS.md` section 10 and applied through the shared theme; dark ink (`#12383E`) used on aqua surfaces for contrast.
- Sign In screen UI (`lib/features/auth/view/sign_in_screen.dart`) with email/password fields, validation, password visibility toggle, and navigation to Sign Up.
- Sign Up screen UI (`lib/features/auth/view/sign_up_screen.dart`) with username/email/password fields, validation, password visibility toggle, and navigation to Sign In.
- Reusable auth widgets (`auth_header.dart`, `auth_text_field.dart`, `auth_primary_button.dart`) inside `lib/features/auth/view/widgets`.
- `main.dart` wired to show the Sign In screen using the shared themes; basic smoke test updated.

## Pending features

- Firebase project configuration (`firebase_options.dart`, platform wiring).
- Firebase Authentication: sign in, sign up, profile (username) stored in Firestore, persistent auth state.
- Auth controller/provider with loading and error states; connect screen callbacks.
- Dashboard / Home screen with total expenses, category/weekly/monthly/yearly filters, recent expenses, and bottom navigation.
- Add Expense screen and Firestore writes with user UID.
- History screen with Firestore expense list.
- Settings screen: profile management, light/dark theme selection, custom categories, logout.
- Firestore security rules so users can only access their own data.
- Wireframe-based visual refinement once the wireframe image is available in the project.

## Firebase configuration

- Not configured yet. No Firebase dependencies added and no `firebase_options.dart` generated.

## Known issues

- The hand-drawn wireframe image was not available as a file in the project, so the first auth UI pass follows the written requirements in `AGENTS.md` (modern, clean, minimal, responsive).
- The Sign In and Sign Up buttons currently validate the forms but do not call Firebase; callbacks are provided for the future auth controller.
