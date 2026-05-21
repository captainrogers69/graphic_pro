import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../core/result.dart';
import '../../graphql/queries.graphql.dart';
import '../models/country_model.dart';

abstract interface class CountryRemoteDataSource {
  Future<Result<CountryModel, Failure>> getCountry(String code);
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  const CountryRemoteDataSourceImpl(this._client);
  final GraphQLClient _client;

  @override
  Future<Result<CountryModel, Failure>> getCountry(String code) async {
    final result = await _client.query$GetCountry(
      Options$Query$GetCountry(
        variables: Variables$Query$GetCountry(code: code),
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

    final country = result.parsedData?.country;
    if (country == null) {
      return Err(const GraphQLFailure('Country not found'));
    }

    return Ok(CountryModel.fromGql(country));
  }
}
