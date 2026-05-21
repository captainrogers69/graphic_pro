import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../core/result.dart';
import '../../graphql/queries.graphql.dart';
import '../models/talent_search_result_model.dart';

abstract interface class TalentRemoteDataSource {
  Future<Result<TalentSearchResultModel, Failure>> search(String query);
}

class TalentRemoteDataSourceImpl implements TalentRemoteDataSource {
  const TalentRemoteDataSourceImpl(this._client);
  final GraphQLClient _client;

  @override
  Future<Result<TalentSearchResultModel, Failure>> search(String query) async {
    final result = await _client.mutate$TalentSearch(
      Options$Mutation$TalentSearch(
        variables: Variables$Mutation$TalentSearch(query: query),
      ),
    );

    if (result.hasException) {
      final ex = result.exception!;
      if (ex.linkException != null) {
        return Err(NetworkFailure(ex.linkException.toString()));
      }
      final msg = ex.graphqlErrors.map((e) => e.message).join('; ');
      return Err(GraphQLFailure(msg.isNotEmpty ? msg : 'GraphQL error'));
    }

    final payload = result.parsedData?.talentSearch;
    if (payload == null) {
      return Err(const GraphQLFailure('No data returned'));
    }

    return Ok(TalentSearchResultModel.fromGql(payload));
  }
}
