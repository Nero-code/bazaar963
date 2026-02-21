import 'package:dio/dio.dart';

abstract class ClientHelper {
  Future<T> getHandler<T>(
    String urlPart,
    T Function(Map<String, dynamic> json) fromJson, {
    bool needsToken = true,
    Map<String, String>? queryParams,
  });

  Future<List<T>> getListHandler<T>(
    String urlPart,
    T Function(Map<String, dynamic>) fromJson, {
    bool needsToken = true,
    Map<String, String>? queryParams,
  });

  Future<T?> postHandler<T>(
    String urlPart,
    Map<String, dynamic> body, {
    bool needsToken = true,
    T Function(Map<String, dynamic> json)? fromJson,
    void Function(Map<String, dynamic> body)? orElse,
  });

  Future<void> putHandler(String urlPart, Map<String, dynamic> body, {bool needsToken = true});
  Future<void> deleteHandler(String urlPart, {Map<String, dynamic>? body, bool needsToken = true});

  Stream<Result<T>> uploadFile<T>({
    required String url,
    required FormData formData,
    required T Function(Map<String, dynamic> json) onResult,
    bool needsToken = true,
  });
}

class Result<T> {
  final T? data;
  final String? error;
  final double progress;
  const Result({required this.data, required this.error, required this.progress});

  Result<R> map<R>(R? Function(T? res) mapper) => Result(data: mapper(data), error: error, progress: progress);
}
