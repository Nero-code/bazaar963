import 'dart:convert';
import 'dart:io';

import 'package:bazaar963/app/services/client_helper.dart';
import 'package:bazaar963/app/services/single_token_service.dart';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class DioClientHelper implements ClientHelper {
  const DioClientHelper({required Dio client, required SingleTokenService tokenService, required Logger logger})
    : _tokenService = tokenService,
      _client = client,
      _logger = logger;

  final Dio _client;
  final SingleTokenService _tokenService;
  final Logger _logger;

  ///  For more custom behaviour
  Dio get client => _client;

  ///  For more custom behaviour
  SingleTokenService get tokenService => _tokenService;

  @override
  Future<T> getHandler<T>(
    String url,
    T Function(Map<String, dynamic> json) fromJson, {
    bool? needsToken,
    Map<String, String>? queryParams,
  }) async {
    final Response<Map<String, dynamic>> res;
    try {
      final r = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken ?? true)),
      );
      res = castResponse(r);
    } catch (e) {
      _logger.e("caught Exception in getHandler ${e.toString()}");
      // if (e is DioException) _catchException(e);
      rethrow;
    }
    _logger.t("getHandler code: ${res.statusCode}");
    _logger.t("getHandler body: ${res.data}");

    // if (res.data == null || res.data!.isEmpty) throw NoContentException();
    return fromJson(res.data!);
  }

  @override
  Future<List<T>> getListHandler<T>(
    String url,
    T Function(Map<String, dynamic>) fromJson, {
    bool? needsToken,
    Map<String, String>? queryParams,
  }) async {
    _logger.t("getListHandler: $url");
    final Response<List<Map<String, dynamic>>> res;
    try {
      final r = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken ?? true)),
      );
      res = Response(
        requestOptions: r.requestOptions,
        extra: r.extra,
        statusMessage: r.statusMessage,
        statusCode: r.statusCode,
        isRedirect: r.isRedirect,
        redirects: r.redirects,
        headers: r.headers,
        data: r.data as List<Map<String, dynamic>>,
      );
    } catch (e) {
      // if (e is DioException) _catchException(e);

      _logger.e('Error!', error: e);
      rethrow;
    }
    _logger.t("getListHandler code: ${res.statusCode}");
    _logger.t("getListHandler body: ${res.data}");

    // if ((res.data as List).isEmpty) throw NoContentException();

    final data = res.data as List;
    return data.map((e) => fromJson(e)).toList();
  }

  @override
  Future<T?> postHandler<T>(
    String url,
    Map<String, dynamic> body, {
    bool? needsToken,
    T Function(Map<String, dynamic> json)? fromJson,
    void Function(Map<String, dynamic> body)? orElse,
  }) async {
    _logger.t("postHandler: $url");

    final Response<Map<String, dynamic>> res;
    try {
      final r = await _client.post(
        url,
        options: Options(headers: await getHeader(needsToken ?? true)),
        data: jsonEncode(body),
      );

      res = castResponse(r);
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }

    _logger.t("postHandler code: ${res.statusCode}");
    _logger.t("postHandler body: ${res.data}");

    if (res.statusCode == HttpStatus.created) {
      if (fromJson != null) {
        return fromJson(res.data!);
      }
      if (orElse != null) {
        orElse(res.data!);
      }
    }

    return null;
  }

  @override
  Future<void> putHandler(String url, Map<String, dynamic> body, {bool? needsToken}) async {
    final Response<Map<String, dynamic>> res;
    try {
      final r = await _client.put(
        url,
        options: Options(headers: await getHeader(needsToken ?? true)),
        data: body,
      );
      res = castResponse(r);
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }

    _logger.t("putHandler code: ${res.statusCode}");
    _logger.t("putHandler body: ${res.data}");
  }

  @override
  Future<void> deleteHandler(String url, {Map<String, dynamic>? body, needsToken = true}) async {
    final Response<Map<String, dynamic>> res;

    try {
      res = await _client.delete(
        url,
        options: Options(headers: await getHeader(needsToken)),
        data: body,
      );
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }
    _logger.t("deleteHandler code: ${res.statusCode}");
    _logger.t("deleteHandler body: ${res.data}");
  }

  Future<Map<String, String>> getHeader(bool needToken) async {
    return {if (needToken) 'Authorization': "Bearer ${await _tokenService.getAccessToken()}"};
  }

  @override
  Stream<double> uploadFile({required String url, required File file, bool? needsToken}) async* {
    _logger.t("postMultipart: $url");

    final fileName = file.path.split('/').last;
    final formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        file.path,
        filename: fileName,
        contentType: DioMediaType('image', fileName.split('.').last),
      ),
    });

    final Response<Map<String, dynamic>> res;
    try {
      res = await _client.post(
        url,
        data: formData,
        options: Options(headers: await getHeader(needsToken ?? true)),
        onSendProgress: (sent, total) {
          _logger.t('Upload progress: ${(sent / total * 100).toStringAsFixed(2)}%');
        },
      );
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }

    _logger.t("postMultipart code: ${res.statusCode}");
    _logger.t("postMultipart body: ${res.data}");
  }

  Response<Map<String, dynamic>> castResponse(Response r) {
    if (r.data is! Map<String, dynamic>) {
      return Response<Map<String, dynamic>>(
        requestOptions: r.requestOptions,
        extra: r.extra,
        statusMessage: r.statusMessage,
        statusCode: r.statusCode,
        isRedirect: r.isRedirect,
        redirects: r.redirects,
        headers: r.headers,
        data: {'data': r.data},
      );
    }
    return Response(
      requestOptions: r.requestOptions,
      extra: r.extra,
      statusMessage: r.statusMessage,
      statusCode: r.statusCode,
      isRedirect: r.isRedirect,
      redirects: r.redirects,
      headers: r.headers,
      data: r.data as Map<String, dynamic>,
    );
  }
}
