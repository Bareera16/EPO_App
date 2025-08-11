import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class ApiService {
  ApiService({String? baseUrl})
      : _baseUrl = baseUrl ?? const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8000');

  final String _baseUrl;

  Uri _uri(String path) => Uri.parse('$_baseUrl$path');

  Future<({bool ok, String? error})> submitBuyRequest({
    required String name,
    required String email,
    required String phone,
    required int credits,
    String? organization,
    required String reason,
  }) async {
    try {
      final response = await http.post(
        _uri('/api/buy-requests'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          'name': name,
          'email': email,
          'phone': phone,
          'credits': credits,
          'organization': organization,
          'reason': reason,
        }),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return (ok: true, error: null);
      }
      return (ok: false, error: 'Failed (${response.statusCode}): ${response.body}');
    } catch (e) {
      return (ok: false, error: e.toString());
    }
  }

  Future<({bool ok, String? error})> submitSellRequest({
    required String activityType,
    required double quantity,
    required String unit,
    required double calculatedCredits,
    required double creditsToSell,
    required String contactDetails,
    required String bankDetails,
    List<int>? webImageBytes,
    String? imagePath,
    String? imageFilename,
  }) async {
    try {
      final uri = _uri('/api/credit-sale-requests');
      final request = http.MultipartRequest('POST', uri);

      request.fields.addAll({
        'activity_type': activityType,
        'quantity': quantity.toString(),
        'unit': unit,
        'calculated_credits': calculatedCredits.toString(),
        'credits_to_sell': creditsToSell.toString(),
        'contact_details': contactDetails,
        'bank_details': bankDetails,
      });

      if (kIsWeb) {
        if (webImageBytes == null) {
          return (ok: false, error: 'Missing image bytes');
        }
        request.files.add(
          http.MultipartFile.fromBytes(
            'verification_image',
            webImageBytes,
            filename: imageFilename ?? 'verification.jpg',
          ),
        );
      } else {
        if (imagePath == null) {
          return (ok: false, error: 'Missing image path');
        }
        request.files.add(await http.MultipartFile.fromPath(
          'verification_image',
          imagePath,
        ));
      }

      final streamed = await request.send();
      final resp = await http.Response.fromStream(streamed);
      if (resp.statusCode >= 200 && resp.statusCode < 300) {
        return (ok: true, error: null);
      }
      return (ok: false, error: 'Failed (${resp.statusCode}): ${resp.body}');
    } catch (e) {
      return (ok: false, error: e.toString());
    }
  }
}