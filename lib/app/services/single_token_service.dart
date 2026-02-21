import 'dart:convert';

import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/errors/exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

class SingleTokenService {
  static const _accessTokenKey = 'access_token';
  static const _expirationDate = 'access_token_expiration_date';

  final FlutterSecureStorage _storage;
  final Dio _client;
  final Logger _logger;
  const SingleTokenService({required FlutterSecureStorage storage, required Dio client, required Logger logger})
    : _storage = storage,
      _client = client,
      _logger = logger;

  Future<void> saveAccessToken(String accessToken, DateTime expireDate) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _expirationDate, value: expireDate.toIso8601String());
  }

  Future<String?> getAccessToken() async {
    _logger.t('Getting Access Token');
    if (await isTokenValid()) {
      return await _storage.read(key: _accessTokenKey);
    }
    throw InvalidTokenException();
  }

  Future<bool> isTokenValid() async {
    final token = await _storage.read(key: _accessTokenKey);
    final expirationDateString = await _storage.read(key: _expirationDate);
    _logger.t('token: ${token?.length},\nexpirationDate $expirationDateString)');
    if (token == null || token.isEmpty || expirationDateString == null || expirationDateString.isEmpty) {
      _logger.i('Token either not found or has expired!');
      return false;
    }
    final expirationDate = DateTime.parse(expirationDateString);
    if (expirationDate.difference(DateTime.now()).inDays <= 0) {
      _logger.i('Found token but it has expired');
      deleteAccessToken();
      return false;
    }
    if (expirationDate.difference(DateTime.now()).inDays < 6) {
      _refreshToken(token);
    }
    return true;
  }

  Future<void> _refreshToken(String oldToken) async {
    final res = await _client.get(
      ApiRoutes.requestOtp,
      options: Options(
        headers: {
          'Authorization': 'Bearer $oldToken',
          'content-type': 'application/json;charset=utf-8',
          'accept': 'application/json',
        },
      ),
    );
    _logger.d('Token: ${res.statusCode} : ${res.data}');
    if (res.statusCode == 200 || res.statusCode == 201) {
      final token = jsonDecode(res.data)['token'] as String;
      await _storage.write(key: _accessTokenKey, value: token);
      await _storage.write(key: _expirationDate, value: DateTime.now().toIso8601String());
      _logger.t('Token Refreshed Successfully! : ${res.statusCode}');
    }
  }

  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _expirationDate);
  }
}
