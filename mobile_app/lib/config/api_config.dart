class ApiConfig {
  ApiConfig._();

  /// Base URL for the API.
  /// Can be set via --dart-define=API_BASE_URL=<url>
  /// Example: flutter run --dart-define=API_BASE_URL=http://192.168.1.100:5150
  /// For network usage, use your computer's LAN IP address (e.g., http://192.168.1.100:5150)
  static String get baseUrl {
    const envValue = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://localhost:5150',
    );

    // Always print the URL being used for debugging
    print('API Base URL: $envValue');

    return envValue;
  }

  /// Validates that the base URL is properly formatted
  static bool get isValid {
    try {
      final uri = Uri.parse(baseUrl);
      return uri.hasScheme && uri.hasAuthority;
    } catch (_) {
      return false;
    }
  }
}
