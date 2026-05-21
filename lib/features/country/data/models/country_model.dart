import '../../domain/entities/country.dart';
import '../../graphql/queries.graphql.dart';

class CountryModel extends Country {
  const CountryModel({
    required super.code,
    required super.name,
    required super.emoji,
    super.capital,
    super.currency,
  });

  factory CountryModel.fromGql(Query$GetCountry$country g) {
    return CountryModel(
      code: g.code,
      name: g.name,
      emoji: g.emoji,
      capital: g.capital,
      currency: g.currency,
    );
  }
}
