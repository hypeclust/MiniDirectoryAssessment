# App Icon Setup Guide

This guide will help you set up a custom app icon for the Mini Directory app.

## Quick Setup

1. **Add your icon image:**
   - Create or download a square image (1024x1024 pixels recommended)
   - Save it as `app_icon.png` in `mobile_app/assets/images/`
   - For adaptive icon (Android), also create `app_icon_foreground.png` (same size, optional)

2. **Install dependencies and generate icons:**
   ```bash
   cd mobile_app
   flutter pub get
   flutter pub run flutter_launcher_icons
   ```

3. **Rebuild the app:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

**Note:** The `assets/images/` directory already exists. Add `app_icon.png` in that location before running the commands above.

## Icon Requirements

### Main Icon (app_icon.png)
- **Size**: 1024x1024 pixels (square)
- **Format**: PNG with transparency
- **Design**: Should work well at small sizes (48x48 to 512x512)
- **Location**: `mobile_app/assets/images/app_icon.png`

### Adaptive Icon Foreground (app_icon_foreground.png) - Optional
- **Size**: 1024x1024 pixels (square)
- **Format**: PNG with transparency
- **Design**: Icon should be centered, with safe zone (inner 66% of image)
- **Location**: `mobile_app/assets/images/app_icon_foreground.png`

## Icon Design Guidelines

Recommended attributes for this application:
- Directory or address-book metaphor to reflect the directory purpose
- People/team imagery to represent employees
- List/grid treatment to indicate browsing
- Indigo (#6366F1) as a primary color to align with the app theme

## Icon Creation Resources

When a bespoke icon is not yet available, consider the following tools:
- [AppIcon.co](https://www.appicon.co/) – generates platform icons from a source image
- [IconKitchen](https://icon.kitchen/) – Google adaptive icon generator
- [Canva](https://www.canva.com/) – general design tool
- [Figma](https://www.figma.com/) – design system tool

## Manual Icon Setup (Alternative)

If you prefer to set icons manually:

### Android
Replace icons in:
- `android/app/src/main/res/mipmap-mdpi/ic_launcher.png` (48x48)
- `android/app/src/main/res/mipmap-hdpi/ic_launcher.png` (72x72)
- `android/app/src/main/res/mipmap-xhdpi/ic_launcher.png` (96x96)
- `android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png` (144x144)
- `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png` (192x192)

### iOS
Replace icons in:
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- Multiple sizes required (see Contents.json for list)

### Web
Replace icons in:
- `web/icons/Icon-192.png` (192x192)
- `web/icons/Icon-512.png` (512x512)
- `web/icons/Icon-maskable-192.png` (192x192)
- `web/icons/Icon-maskable-512.png` (512x512)

## Troubleshooting

**Icons not updating?**
1. Run `flutter clean`
2. Delete build folders
3. Run `flutter pub run flutter_launcher_icons` again
4. Rebuild the app

**Icon looks blurry?**
- Ensure source image is at least 1024x1024 pixels
- Use PNG format with no compression artifacts
- Avoid text in icon (use simple shapes/symbols)

**Adaptive icon not working?**
- Ensure `app_icon_foreground.png` exists
- Check that adaptive_icon_background color is set correctly
- Verify Android minSdk is 21 or higher

## Current Configuration

The app is configured to use:
- **Main icon**: `assets/images/app_icon.png`
- **Adaptive foreground**: `assets/images/app_icon_foreground.png`
- **Adaptive background color**: #6366F1 (Indigo)
- **App name**: "Mini Directory"

Once the assets are in place, running the launcher icon command will regenerate icons for every supported platform.

