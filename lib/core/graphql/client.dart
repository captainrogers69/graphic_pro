import 'package:graphql_flutter/graphql_flutter.dart';
import '../config/api_config.dart';
import 'auth_link.dart';
import 'error_link.dart';

GraphQLClient createClient({required TokenStorage tokens}) {
  final httpLink = HttpLink(
    ApiConfig.endpoint,
    defaultHeaders: const {
      'x-device-id': ApiConfig.deviceId,
      'x-fingerprint': ApiConfig.fingerprint,
    },
  );
  final authLink = buildAuthLink(tokens);
  final errorLink = buildErrorLink();

  return GraphQLClient(
    link: authLink.concat(errorLink.concat(httpLink)),
    cache: GraphQLCache(),
    defaultPolicies: DefaultPolicies(
      query: Policies(fetch: FetchPolicy.cacheAndNetwork),
    ),
  );
}
