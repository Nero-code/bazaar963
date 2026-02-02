import 'dart:io';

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

  Stream<double> uploadFile({required String url, required File file, bool needsToken = true});
  // Stream<T> downloadFile<T>({required String url, bool needsToken = true});
}
