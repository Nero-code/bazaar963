import 'package:bazaar963/app/services/single_token_service.dart';
import 'package:logger/logger.dart';

abstract class AccountLocalSource {
  Future<void> saveUser(String token, DateTime expireDate);
  Future<bool> isLogged();
  Future<void> logout();
}

class AccountLocalSourceImpl implements AccountLocalSource {
  final SingleTokenService _tokenService;
  final Logger _logger;

  AccountLocalSourceImpl({required SingleTokenService tokenService, required Logger logger})
    : _tokenService = tokenService,
      _logger = logger;

  @override
  Future<void> saveUser(String token, DateTime expireDate) {
    return _tokenService.saveAccessToken(token, expireDate);
  }

  @override
  Future<bool> isLogged() {
    return _tokenService.isTokenValid();
  }

  @override
  Future<void> logout() {
    return _tokenService.deleteAccessToken();
  }
}
