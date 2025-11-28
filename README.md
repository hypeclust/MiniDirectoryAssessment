# Mini Directory Assessment

This repository contains an employee directory solution composed of an ASP.NET Core Web API and a Flutter mobile client. The backend exposes REST endpoints backed by an in-memory data store, while the mobile application consumes those endpoints to present a searchable directory.

# Clone the repository

```bash
git clone https://github.com/your-username/MiniDirectoryAssessment.git
cd MiniDirectoryAssessment
```

## Project Layout

```
MiniDirectoryAssessment/
├── Backend_API/   # .NET 8 Web API (Employees)
└── mobile_app/    # Flutter application (list + detail + search)
```

## Prerequisites

- [.NET 8 SDK](https://dotnet.microsoft.com/download)
- [Flutter SDK 3.24+](https://docs.flutter.dev/get-started/install) with a configured emulator/simulator or physical device
- (Optional) Android Studio / Xcode for platform tooling

## Running the Backend API

```bash
cd Backend_API
dotnet restore
dotnet run
```

The API listens on `http://localhost:5150` and is accessible from your network at `http://YOUR_NETWORK_IP:5150`.  
See `SETUP.md` for detailed step-by-step instructions (firewall, network, troubleshooting).

**Note**: Make sure your firewall allows incoming connections on port 5150 if accessing from a network device.

Endpoints:

- `GET /api/employees` – list employees (optional `?search=` query)
- `GET /api/employees/{id}` – single employee
- `POST /api/employees` – add employee (server validates duplicates using email)

The API seeds five employees, provides permissive CORS for local development, and prevents duplicate entries via email.

## Running the Flutter App

```bash
cd mobile_app
flutter pub get
flutter run --dart-define=API_BASE_URL=http://YOUR_NETWORK_IP:5150
```

Full setup (including device connectivity notes and icon generation) is described in `SETUP.md` and `ICON_SETUP.md`.

### Connectivity Notes

**For Network Usage (Physical Device or Emulator on Same Network):**

1. Find your computer's LAN IP address:

   - **Windows**: Run `ipconfig` and look for "IPv4 Address" under your active network adapter
   - **macOS/Linux**: Run `ifconfig` or `ip addr` and look for your network interface's IP (usually starts with 192.168.x.x or 10.x.x.x)

2. Use your network IP when running the app:
   ```bash
   flutter run --dart-define=API_BASE_URL=http://192.168.1.100:5150
   ```
   (Replace `192.168.1.100` with your actual IP address)

| Platform         | API Base URL to use                                                       |
| ---------------- | ------------------------------------------------------------------------- |
| Android emulator | `http://10.0.2.2:5150` (localhost alias) or `http://YOUR_NETWORK_IP:5150` |
| iOS simulator    | `http://127.0.0.1:5150` (localhost) or `http://YOUR_NETWORK_IP:5150`      |
| Physical device  | `http://YOUR_NETWORK_IP:5150` (must be on same network)                   |

**Important**: Make sure both your computer (running the API) and your mobile device/emulator are on the same network.

Override the default URL via `--dart-define=API_BASE_URL=<value>` when launching `flutter run`.

## Mobile App Features

- Employee list backed by the API
- Detail screen showing name, role, and email
- Search-as-you-type filtering
- Pull-to-refresh to re-request the API
- Add Employee form with validation (API POST + duplicate protection)
- Basic loading, error, and empty states with retry actions
- Theming aligned app icon (see `ICON_SETUP.md`)

## Testing Tips

1. Start the API first (`dotnet run`).
2. For Android emulators, always use `10.0.2.2` when pointing to localhost.
3. If you switch networks/devices, update the `API_BASE_URL`.

For more detailed setup and troubleshooting guidance, read `SETUP.md`. To personalize the app icon across platforms, follow `ICON_SETUP.md`.
