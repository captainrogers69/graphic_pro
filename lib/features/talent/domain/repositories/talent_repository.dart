import '../../../../core/result.dart';
import '../entities/talent_search_result.dart';

abstract interface class TalentRepository {
  Future<Result<TalentSearchResult, Failure>> search(String query);
}
