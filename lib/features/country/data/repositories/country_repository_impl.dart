import '../../../../core/result.dart';
import '../../domain/entities/country.dart';
import '../../domain/repositories/country_repository.dart';
import '../datasources/country_remote_data_source.dart';

class CountryRepositoryImpl implements CountryRepository {
  const CountryRepositoryImpl(this._dataSource);
  final CountryRemoteDataSource _dataSource;

  @override
  Future<Result<Country, Failure>> getCountry(String code) =>
      _dataSource.getCountry(code);
}
