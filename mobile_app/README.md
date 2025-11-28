# Mobile Application

This folder contains the Flutter client for the Mini Directory project. The application consumes the ASP.NET Core API to display and manage employee information.

## Key Features

- Employee list backed by the API
- Detail view with name, role, email
- Search with incremental filtering
- Pull-to-refresh
- Add Employee form that posts to the API (includes duplicate detection on the server)

## Development

All setup steps, environment prerequisites, and troubleshooting notes are documented in the repository-level `SETUP.md`. Refer to that document before running `flutter run`.

## App Icon

Guidance for generating platform icons is available in `ICON_SETUP.md`. Place icon assets in `assets/images/` and run `flutter pub run flutter_launcher_icons` to regenerate platform-specific icons.
