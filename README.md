# Mini Directory Assessment

Simple employee directory that pairs an ASP.NET Core Web API with a Flutter mobile client.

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

**Note**: Make sure your firewall allows incoming connections on port 5150 if accessing from a network device.

Endpoints:

- `GET /api/employees` – list employees (optional `?search=` query)
- `GET /api/employees/{id}` – single employee

The API seeds five employees and enables permissive CORS for local development.

## Running the Flutter App

```bash
cd mobile_app
flutter pub get
flutter run --dart-define=API_BASE_URL=http://YOUR_NETWORK_IP:5150
```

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
- Basic loading and error states

## Testing Tips

1. Start the API first (`dotnet run`).
2. For Android emulators, always use `10.0.2.2` when pointing to localhost.
3. If you switch networks/devices, update the `API_BASE_URL`.
