import 'dart:async';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart' as dio;
import 'package:e_commerce_with_odoo/core/services/language_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'dio_client.dart';

mixin ApiClient {
  // Private fields
  DioClient? _httpClient;
  String? _baseUrl;

  // Getters
  DioClient get httpClient => _httpClient!;

  String get baseUrl => _baseUrl!;

  PersistCookieJar? get cookieJar => _httpClient!.cookieJar;

  // Initialization
  Future<void> init(String baseUrl, {String? language}) async {
    try {
      _baseUrl = baseUrl;
      // if (_baseUrl == null || _baseUrl!.isEmpty) {
      //   throw StateError('Invalid server URL');
      // }
      String defaultLanguage =
          Get.find<LanguageService>().isEn ? 'en_US' : 'ar_001';
      _baseUrl = _normalizeUrl(_baseUrl!);
      _httpClient = DioClient(
        _baseUrl!,
        dio.Dio(),
        language: language ?? defaultLanguage,
      );
    } catch (e) {
      debugPrint('Failed to initialize ApiClient: $e');
      rethrow;
    }
  }

  String getApiBaseUrl(String path) {
    if (path.isEmpty) {
      return baseUrl;
    }
    return Uri.parse(baseUrl).resolve(path).toString();
  }

  // Private helpers
  String _normalizeUrl(String url) {
    var normalized = url.trim();
    if (!normalized.startsWith('http://') &&
        !normalized.startsWith('https://')) {
      normalized = 'https://$normalized';
    }
    return normalized.endsWith('/') ? normalized : '$normalized/';
  }
}
