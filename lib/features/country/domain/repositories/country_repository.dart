import '../../../../core/result.dart';
import '../entities/country.dart';

abstract interface class CountryRepository {
  Future<Result<Country, Failure>> getCountry(String code);
}
