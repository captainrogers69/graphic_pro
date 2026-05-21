import 'package:graphql_flutter/graphql_flutter.dart';

ErrorLink buildErrorLink() {
  return ErrorLink(onException: _handleException);
}

Stream<Response>? _handleException(
  Request request,
  NextLink forward,
  LinkException exception,
) {
  // TODO: inspect exception for UNAUTHENTICATED, refresh token, retry
  return null;
}
