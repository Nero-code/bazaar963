import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/errors/exceptions.dart';

abstract class AuthRemoteSource {
  Future<void> registerEmail(String email);
  Future<String> verifyCode(String email, String code);
}

class AuthRemoteSourceImpl implements AuthRemoteSource {
  final DioClientHelper _client;

  AuthRemoteSourceImpl({required DioClientHelper client}) : _client = client;

  @override
  Future<void> registerEmail(String email) {
    return _client.postHandler(ApiRoutes.requestOtp, {'email': email}, needsToken: false);
  }

  @override
  Future<String> verifyCode(String email, String code) async {
    final res = await _client.postHandler(
      ApiRoutes.verifyOtp,
      {'email': email, 'otp': code},
      needsToken: false,
      fromJson: (json) => json['token'] as String,
    );
    if (res == null) throw InvalidTokenException();
    return res;
  }
}
