# App Icon Assets

Place your app icon files here:

1. **app_icon.png** - Main app icon (1024x1024 pixels)
   - This will be used for all platforms
   - Should be a square image with transparency

2. **app_icon_foreground.png** - Adaptive icon foreground (1024x1024 pixels) - Optional
   - Used for Android adaptive icons
   - Icon should be centered with safe zone (inner 66% of image)

## Quick Start

1. Add your `app_icon.png` file here
2. (Optional) Add `app_icon_foreground.png` for Android adaptive icon
3. Run:
   ```bash
   flutter pub run flutter_launcher_icons
   ```
4. Rebuild the Flutter app

The command generates platform-specific icons for all targets.

## Icon Design Tips

- Keep it simple - icons are viewed at small sizes
- Use high contrast colors
- Avoid fine details
- Test at 48x48 pixels to ensure readability
- Use the app's theme color (Indigo #6366F1) for consistency
- See `ICON_SETUP.md` for full instructions and troubleshooting tips

