import 'package:flutter/foundation.dart';

// API_BASE_URL is the server root (without /api), for example:
// flutter run --dart-define=API_BASE_URL=https://your-app.onrender.com
const String _configuredApiRoot = String.fromEnvironment('API_BASE_URL');

String get _defaultApiRoot {
  // Default to local development server
  return 'http://10.0.2.2:4000';
}

final String apiBaseUrlNoPrefix =
    (_configuredApiRoot.isEmpty ? _defaultApiRoot : _configuredApiRoot)
        .replaceFirst(RegExp(r'/$'), '');

final String apiBaseUrl = '$apiBaseUrlNoPrefix/api';
