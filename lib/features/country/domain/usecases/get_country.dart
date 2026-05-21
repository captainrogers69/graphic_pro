import '../../../../core/result.dart';
import '../entities/country.dart';
import '../repositories/country_repository.dart';

class GetCountry {
  const GetCountry(this._repository);
  final CountryRepository _repository;

  Future<Result<Country, Failure>> call(String code) =>
      _repository.getCountry(code);
}
