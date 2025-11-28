# Setup Guide - Mini Directory Assessment

This guide will walk you through setting up and running the Mini Directory application from scratch.

## Prerequisites

### Required Software

1. **.NET 8 SDK**
   - Download from: https://dotnet.microsoft.com/download/dotnet/8.0
   - Verify installation:
     ```bash
     dotnet --version
     ```
     Should show version 8.x.x or higher

2. **Flutter SDK**
   - Download from: https://docs.flutter.dev/get-started/install
   - Verify installation:
     ```bash
     flutter --version
     flutter doctor
     ```
   - Ensure Flutter SDK 3.24+ is installed

3. **Development Tools (Optional but Recommended)**
   - **Android Studio** - For Android development and emulator
   - **Xcode** (macOS only) - For iOS development
   - **Visual Studio Code** or **Visual Studio** - Code editor
   - **Git** - Version control

### System Requirements

- **Windows**: Windows 10/11 (64-bit)
- **macOS**: macOS 10.14 or later
- **Linux**: Ubuntu 18.04+ or equivalent

## Step 1: Clone/Download the Project

If using Git:
```bash
git clone <repository-url>
cd MiniDirectoryAssessment
```

Or extract the project folder to your desired location.

## Step 2: Backend API Setup

### 2.1 Navigate to Backend Directory
```bash
cd Backend_API
```

### 2.2 Restore Dependencies
```bash
dotnet restore
```

This will download all required NuGet packages.

### 2.3 Verify Project Structure
You should see:
- `Program.cs` - Main application entry point
- `Controllers/EmployeesController.cs` - API endpoints
- `Data/EmployeeStore.cs` - In-memory data store
- `Models/Employee.cs` - Employee model
- `Backend_API.csproj` - Project file

### 2.4 Run the Backend API
```bash
dotnet run
```

**Expected Output:**
```
==========================================
  API Server is running!
==========================================
  Local:   http://localhost:5150
  Network: http://10.154.163.188:5150

  Use one of the network URLs above for your Flutter app:
  flutter run --dart-define=API_BASE_URL=http://10.154.163.188:5150
==========================================
```

**Important Notes:**
- The API will automatically detect your network IP addresses
- Keep this terminal window open while developing
- The API listens on port **5150** by default
- You can test the API by opening `http://localhost:5150/api/employees` in your browser
- Use `POST /api/employees` to add new entries; the server prevents duplicates by email

### 2.5 Verify API is Working

**Option 1: Browser Test**
- Open: `http://localhost:5150/api/employees`
- You should see JSON data with 5 employees

**Option 2: PowerShell Test (Windows)**
```powershell
Invoke-WebRequest -Uri "http://localhost:5150/api/employees" -Method GET
```

**Option 3: curl Test**
```bash
curl http://localhost:5150/api/employees
```

## Step 3: Mobile App Setup

### 3.1 Navigate to Mobile App Directory
Open a **new terminal window** (keep backend running) and:
```bash
cd mobile_app
```

### 3.2 Install Flutter Dependencies
```bash
flutter pub get
```

This will download all required packages from `pubspec.yaml`.

### 3.3 Verify Flutter Setup
```bash
flutter doctor
```

Ensure you have at least one device/emulator available:
- Physical device connected via USB
- Android emulator running
- iOS simulator (macOS only)

### 3.4 Get Your Network IP Address

**Windows:**
```powershell
ipconfig
```
Look for "IPv4 Address" under your active network adapter (e.g., 192.168.1.100)

**macOS/Linux:**
```bash
ifconfig
# or
ip addr
```
Look for your network interface IP (usually starts with 192.168.x.x or 10.x.x.x)

### 3.5 Run the Mobile App

**For Android Emulator:**
```bash
flutter run --dart-define=API_BASE_URL=http://10.154.163.188:5150
```
(Replace `10.154.163.188` with your actual network IP)

**For iOS Simulator:**
```bash
flutter run --dart-define=API_BASE_URL=http://10.154.163.188:5150
```

**For Physical Device:**
```bash
flutter run --dart-define=API_BASE_URL=http://10.154.163.188:5150
```
(Make sure device is on the same Wi-Fi network)

**Alternative: Using localhost aliases**
- Android Emulator: `http://10.0.2.2:5150`
- iOS Simulator: `http://127.0.0.1:5150`

### 3.6 Verify App is Running

You should see:
- App launches on your device/emulator
- Console shows: `API Base URL: http://...`
- Employee list loads with 5 employees
- No connection errors

### 3.7 Customize the App Icon (Optional)

1. Place `app_icon.png` (1024x1024 PNG) inside `mobile_app/assets/images/`
2. (Optional) Place `app_icon_foreground.png` for Android adaptive icons
3. Run:
   ```bash
   flutter pub run flutter_launcher_icons
   ```
4. Rebuild the app

See `ICON_SETUP.md` for detailed design guidelines.

## Step 4: Network Configuration

### 4.1 Firewall Configuration (Windows)

If the mobile app cannot connect to the backend:

1. **Allow Port 5150 in Windows Firewall:**
   ```powershell
   # Run PowerShell as Administrator
   New-NetFirewallRule -DisplayName "Allow API Port 5150" -Direction Inbound -LocalPort 5150 -Protocol TCP -Action Allow
   ```

2. **Or use Windows Firewall GUI:**
   - Open Windows Defender Firewall
   - Click "Advanced settings"
   - Click "Inbound Rules" → "New Rule"
   - Select "Port" → TCP → Specific local ports: 5150
   - Allow the connection

### 4.2 Network Requirements

- **Backend and Mobile Device must be on the same network**
- If using a physical device, ensure it's connected to the same Wi-Fi
- Corporate networks may block connections - use a personal hotspot if needed

### 4.3 Verify Network Connectivity

**From Mobile Device/Emulator:**
- Try accessing `http://YOUR_IP:5150/api/employees` in a browser
- If it works in browser, the Flutter app should work too

## Step 5: Testing the Application

### 5.1 Test Basic Functionality

1. **View Employee List**
   - App should display 5 employees
   - Each shows name and role

2. **View Employee Details**
   - Tap any employee
   - Should show full details (Name, Role, Email)

3. **Search Employees**
   - Type in search bar
   - List should filter in real-time
   - Clear search to see all employees

4. **Pull to Refresh**
   - Pull down on the list
   - Should refresh data from API

5. **Add Employee**
   - Tap "+" button in app bar
   - Fill in the form (Name, Role, Email required)
   - Submit
   - New employee should appear in list

### 5.2 Test API Endpoints

**GET /api/employees**
```bash
curl http://localhost:5150/api/employees
```

**GET /api/employees/{id}**
```bash
curl http://localhost:5150/api/employees/1
```

**POST /api/employees**
```bash
curl -X POST http://localhost:5150/api/employees \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","role":"Developer","email":"test@example.com","photoUrl":""}'
```

## Troubleshooting

### Backend Issues

**Problem: Port 5150 already in use**
```bash
# Find process using port 5150 (Windows)
netstat -ano | findstr :5150

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

**Problem: API not accessible from network**
- Check firewall settings
- Verify backend is listening on `0.0.0.0:5150` (not just localhost)
- Check `Backend_API/Properties/launchSettings.json` has `"applicationUrl": "http://0.0.0.0:5150"`

**Problem: CORS errors**
- Backend should have CORS enabled (already configured)
- Check console for CORS policy logs

### Mobile App Issues

**Problem: Connection timeout**
- Verify backend is running
- Check network IP is correct
- Ensure both devices on same network
- Check firewall allows port 5150

**Problem: "Cannot connect to server"**
- Verify API URL in console output
- Test API in browser first
- Check Android network security config (already configured for HTTP)

**Problem: App crashes on startup**
- Run `flutter clean`
- Run `flutter pub get`
- Check console for error messages

**Problem: Hot reload not working**
- Press `r` in terminal for hot reload
- Press `R` for hot restart
- Or use IDE hot reload button

### Network Issues

**Problem: Can't find network IP**
- Use `ipconfig` (Windows) or `ifconfig` (macOS/Linux)
- Look for IPv4 address of your active network adapter
- Exclude loopback (127.0.0.1) and link-local addresses

**Problem: Physical device can't connect**
- Ensure device and computer on same Wi-Fi
- Check router doesn't have AP isolation enabled
- Try using computer's mobile hotspot

## Development Workflow

### Recommended Setup

1. **Terminal 1**: Backend API
   ```bash
   cd Backend_API
   dotnet run
   ```

2. **Terminal 2**: Flutter App
   ```bash
   cd mobile_app
   flutter run --dart-define=API_BASE_URL=http://YOUR_IP:5150
   ```

3. **Terminal 3**: Git/Version Control (optional)

### Hot Reload

- **Backend**: Stop and restart `dotnet run` after code changes
- **Flutter**: Use hot reload (`r`) or hot restart (`R`) for UI changes

### Debugging

**Backend Console:**
- Shows all incoming requests
- Displays request method, path, and response status
- Logs employee operations

**Flutter Console:**
- Shows API Base URL on startup
- Displays network requests
- Shows error messages

## Project Structure

```
MiniDirectoryAssessment/
├── Backend_API/              # .NET 8 Web API
│   ├── Controllers/         # API endpoints
│   ├── Data/                # In-memory data store
│   ├── Models/              # Data models
│   └── Program.cs           # Application entry point
│
├── mobile_app/              # Flutter mobile application
│   ├── lib/
│   │   ├── config/          # API configuration
│   │   ├── models/          # Data models
│   │   ├── providers/       # State management
│   │   ├── screens/         # UI screens
│   │   └── services/       # API service layer
│   └── pubspec.yaml        # Dependencies
│
├── README.md                # Project overview
└── SETUP.md                 # This file
```

## Next Steps

After setup is complete:

1. Verify the backend is running and accessible.
2. Verify the mobile app connects to the backend.
3. Test all features (list, search, details, add, refresh).
4. Check console logs for any errors.
5. Customize employee data if needed.

## Additional Resources

- [.NET Documentation](https://docs.microsoft.com/dotnet/)
- [Flutter Documentation](https://docs.flutter.dev/)
- [ASP.NET Core Web API](https://docs.microsoft.com/aspnet/core/web-api/)
- [Flutter HTTP Package](https://pub.dev/packages/http)
- `ICON_SETUP.md` - App icon generation guide

## Support

If you encounter issues not covered in this guide:

1. Check the console output for error messages
2. Verify all prerequisites are installed correctly
3. Ensure network connectivity between devices
4. Review firewall and security settings

---

For further assistance, contact the engineering team or refer to the project documentation referenced above.
