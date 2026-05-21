import '../../../../core/result.dart';
import '../../domain/entities/talent_search_result.dart';
import '../../domain/repositories/talent_repository.dart';
import '../datasources/talent_remote_data_source.dart';

class TalentRepositoryImpl implements TalentRepository {
  const TalentRepositoryImpl(this._dataSource);
  final TalentRemoteDataSource _dataSource;

  @override
  Future<Result<TalentSearchResult, Failure>> search(String query) =>
      _dataSource.search(query);
}
