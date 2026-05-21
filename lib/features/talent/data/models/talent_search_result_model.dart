import '../../domain/entities/talent_search_result.dart';
import '../../graphql/queries.graphql.dart';
import 'talent_model.dart';

class TalentSearchResultModel extends TalentSearchResult {
  const TalentSearchResultModel({
    required super.message,
    required super.status,
    required super.data,
  });

  factory TalentSearchResultModel.fromGql(
      Mutation$TalentSearch$talentSearch g) {
    return TalentSearchResultModel(
      message: g.message,
      status: g.status,
      data: g.data.map(TalentModel.fromGql).toList(),
    );
  }
}
