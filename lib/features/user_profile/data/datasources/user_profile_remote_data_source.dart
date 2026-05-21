import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../core/result.dart';
import '../../graphql/queries.graphql.dart';
import '../models/user_profile_result_model.dart';

abstract interface class UserProfileRemoteDataSource {
  Future<Result<UserProfileResultModel, Failure>> getProfile();
}

class UserProfileRemoteDataSourceImpl implements UserProfileRemoteDataSource {
  const UserProfileRemoteDataSourceImpl(this._client);
  final GraphQLClient _client;

  @override
  Future<Result<UserProfileResultModel, Failure>> getProfile() async {
    final result = await _client.query$GetUserProfile(
      Options$Query$GetUserProfile(),
    );

    if (result.hasException) {
      final ex = result.exception!;
      if (ex.linkException != null) {
        return Err(NetworkFailure(ex.linkException.toString()));
      }
      final msg = ex.graphqlErrors.map((e) => e.message).join('; ');
      return Err(GraphQLFailure(msg.isNotEmpty ? msg : 'GraphQL error'));
    }

    final payload = result.parsedData?.GetUserProfile;
    if (payload == null) {
      return Err(const GraphQLFailure('No data returned'));
    }

    return Ok(UserProfileResultModel.fromGql(payload));
  }
}
