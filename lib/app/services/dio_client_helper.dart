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
    bool needsToken = true,
    Map<String, String>? queryParams,
  }) async {
    final Response<Map<String, dynamic>> res;
    try {
      res = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken)),
      );
    } catch (e) {
      _logger.t("caught Exception in getHandler ${e.toString()}");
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
    needsToken = true,
    Map<String, String>? queryParams,
  }) async {
    _logger.t("getListHandler: $url");
    final Response<Map<String, dynamic>> res;
    try {
      res = await _client.get(
        url,
        queryParameters: queryParams,
        options: Options(headers: await getHeader(needsToken)),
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
    needsToken = true,
    T Function(Map<String, dynamic> json)? fromJson,
    void Function(Map<String, dynamic> body)? orElse,
  }) async {
    _logger.t("postHandler: $url");

    final Response<Map<String, dynamic>> res;
    try {
      res = await _client.post(
        url,
        options: Options(headers: await getHeader(needsToken)),
        data: body,
      );
    } catch (e) {
      // if (e is DioException) _catchException(e);
      rethrow;
    }
    _logger.t(res.realUri);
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
  Future<void> putHandler(String url, Map<String, dynamic> body, {needsToken = true}) async {
    final Response<Map<String, dynamic>> res;
    try {
      res = await _client.put(
        url,
        options: Options(headers: await getHeader(needsToken)),
        data: body,
      );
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
    return {if (needToken) 'Authorization': "Bearer ${ /*await _tokenService.getAccessToken()*/ 'token'}"};
  }

  @override
  Stream<double> uploadFile({required String url, required File file, bool needsToken = true}) async* {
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
        options: Options(headers: await getHeader(needsToken)),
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

  // void _catchException(DioException res) {
  //   _logger.t("catchDioException: ${res.message} : ${res.response?.data}");
  //   switch (res.response!.statusCode) {
  //     case HttpStatus.notFound:
  //       throw NotFoundException();
  //     case HttpStatus.noContent:
  //       throw NoContentException();
  //     case HttpStatus.badRequest:
  //       _logger.e("catchDioException!", error: res);
  //       throw BadRequestException();
  //     case HttpStatus.badGateway:
  //       _logger.e("catchDioException!", error: res);
  //       throw ServerDownException();
  //     default:
  //       _logger.e("catchDioException!", error: res);
  //       throw Exception('Unknown Error');
  //   }
  // }
  //
  // void _catchExc2(DioException e) {
  //   _logger.t("catchDioException: Type: ${e.type}, Message: ${e.message}");
  //
  //   // First, handle errors that happen before a response is received.
  //   // This is where "Wi-Fi but no internet" is caught.
  //   switch (e.type) {
  //     case DioExceptionType.connectionError:
  //     case DioExceptionType.connectionTimeout:
  //     case DioExceptionType.sendTimeout:
  //     case DioExceptionType.receiveTimeout:
  //       throw NoInternetConnectionException();
  //
  //     // This type means we received a response, but the server indicated an error.
  //     case DioExceptionType.badResponse:
  //       final statusCode = e.response?.statusCode;
  //       _logger.t("Bad response with status code: $statusCode");
  //       switch (statusCode) {
  //         case HttpStatus.notFound: // 404
  //           throw NotFoundException();
  //         case HttpStatus.noContent: // 204
  //           throw NoContentException();
  //         case HttpStatus.badRequest: // 400
  //           throw BadRequestException();
  //         case HttpStatus.unauthorized: // 401
  //         case HttpStatus.forbidden: // 403
  //           throw UnauthorizedException();
  //         case HttpStatus.internalServerError: // 500
  //         case HttpStatus.badGateway: // 502
  //         case HttpStatus.serviceUnavailable: // 503
  //           throw ServerDownException();
  //         default:
  //           _logger.e("Unhandled bad response", error: e);
  //           throw Exception('Unknown error with status code: $statusCode');
  //       }
  //
  //     // Handle other specific Dio error types if needed
  //     case DioExceptionType.cancel:
  //       _logger.t("Request was cancelled.");
  //       // Usually, you don't need to throw an exception for a cancelled request.
  //       break;
  //     case DioExceptionType.badCertificate:
  //       throw BadCertificateException();
  //     case DioExceptionType.unknown:
  //       // This could be a DNS issue or a CORS error in web.
  //       // It's a good candidate for a generic "no connection" error.
  //       _logger.e("Unknown error with status code: $e", error: e.error);
  //       throw Exception();
  //   }
  // }
}
