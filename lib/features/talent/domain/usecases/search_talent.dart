import '../../../../core/result.dart';
import '../entities/talent_search_result.dart';
import '../repositories/talent_repository.dart';

class SearchTalent {
  const SearchTalent(this._repository);
  final TalentRepository _repository;

  Future<Result<TalentSearchResult, Failure>> call(String query) =>
      _repository.search(query);
}
