import 'dart:async';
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
    _logger.t('getHandler: $url');
    final Response<Map<String, dynamic>> res;
    try {
      final r = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken ?? true)),
      );
      res = castResponse(r);
    } catch (e) {
      _logger.e('caught Exception in getHandler ${e.toString()}');
      // if (e is DioException) _catchException(e);
      rethrow;
    }
    _logger.t('getHandler code: ${res.statusCode}');
    _logger.t('getHandler body: ${res.data}');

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
    _logger.t('getListHandler: $url');
    // final Response<List<Map<String, dynamic>>> res;
    try {
      final r = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken ?? true)),
      );
      // res = Response(
      //   requestOptions: r.requestOptions,
      //   extra: r.extra,
      //   statusMessage: r.statusMessage,
      //   statusCode: r.statusCode,
      //   isRedirect: r.isRedirect,
      //   redirects: r.redirects,
      //   headers: r.headers,
      //   data: r.data as List<Map<String, dynamic>>,
      // );

      _logger.t('getListHandler code: ${r.statusCode}');
      _logger.t('getListHandler body: ${r.data}');

      final data = r.data as List;
      return data.map((e) => fromJson(e)).toList();
    } catch (e, s) {
      // if (e is DioException) _catchException(e);

      _logger.e('Error in getListHandler!', error: e, stackTrace: s);
      rethrow;
    }

    // if ((res.data as List).isEmpty) throw NoContentException();
  }

  @override
  Future<T?> postHandler<T>(
    String url,
    Map<String, dynamic> body, {
    bool? needsToken,
    T Function(Map<String, dynamic> json)? fromJson,
    void Function(Map<String, dynamic> body)? orElse,
  }) async {
    _logger.t('postHandler: $url');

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

    _logger.t('postHandler code: ${res.statusCode}');
    _logger.t('postHandler body: ${res.data}');

    if (res.statusCode == HttpStatus.created || res.statusCode == HttpStatus.ok) {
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
        data: (body),
      );
      _logger.d(r.data);
      res = castResponse(r);
    } catch (e) {
      _logger.d(e.toString());
      // if (e is DioException) _catchException(e);
      rethrow;
    }

    _logger.t('putHandler code: ${res.statusCode}');
    _logger.t('putHandler body: ${res.data}');
  }

  @override
  Future<void> deleteHandler(String url, {Map<String, dynamic>? body, needsToken = true}) async {
    try {
      final res = await _client.delete(
        url,
        options: Options(headers: await getHeader(needsToken)),
        data: body,
      );

      _logger.t('deleteHandler code: ${res.statusCode}');
      _logger.t('deleteHandler body: ${res.data}');
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }
  }

  Future<Map<String, String>> getHeader(bool needToken) async {
    return {if (needToken) 'Authorization': 'Bearer ${await _tokenService.getAccessToken()}'};
  }

  @override
  Stream<Result<T>> uploadFile<T>({
    required String url,
    required FormData formData,
    required T Function(Map<String, dynamic> json) onResult,
    bool needsToken = true,
  }) async* {
    _logger.t('DioClient -- uploadFile -- postMultipart: $url');

    final stream = StreamController<Result<T>>();
    _client
        .post<Map<String, dynamic>>(
          url,
          data: formData,
          options: Options(headers: await getHeader(needsToken)),
          onSendProgress: (sent, total) {
            print('DioClient -- uploadFile -- onSendProgress -- ${((sent / total) * 100).toInt()}% -- $sent/$total');
            stream.add(Result(data: null, error: null, progress: sent / total));
          },
        )
        .then(
          (value) {
            _logger.d('DioClient -- uploadFile -- then -- ${value.data}');
            stream
              ..add(Result(data: onResult(value.data as Map<String, dynamic>), error: null, progress: 0))
              ..close();
          },
          onError: (e, s) => stream
            ..add(Result(data: null, error: e.toString(), progress: -1))
            ..close(),
        );
    _logger.d('DioClient -- uploadFile -- Returning The Stream');
    yield* stream.stream;
    _logger.d('DioClient -- uploadFile -- then -- ${stream.isClosed}');
    if (!stream.isClosed) {
      await stream.close();
    }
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
