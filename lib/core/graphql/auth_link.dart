import 'package:graphql_flutter/graphql_flutter.dart';

export 'package:graphql_flutter/graphql_flutter.dart' show AuthLink;

abstract class TokenStorage {
  Future<String?> read();
}

class InMemoryTokenStorage implements TokenStorage {
  @override
  Future<String?> read() async => null;
}

class ConstTokenStorage implements TokenStorage {
  const ConstTokenStorage(this._token);
  final String _token;
  @override
  Future<String?> read() async => _token;
}

AuthLink buildAuthLink(TokenStorage tokens) {
  return AuthLink(
    getToken: () async {
      final token = await tokens.read();
      return token == null ? null : 'Bearer $token';
    },
  );
}
