import '../../domain/entities/user_profile_result.dart';
import '../../graphql/queries.graphql.dart';
import 'user_profile_model.dart';

class UserProfileResultModel extends UserProfileResult {
  const UserProfileResultModel({
    required super.message,
    required super.status,
    required super.data,
  });

  factory UserProfileResultModel.fromGql(
      Query$GetUserProfile$GetUserProfile g) {
    return UserProfileResultModel(
      message: g.message,
      status: g.status,
      data: UserProfileModel.fromGql(g.data),
    );
  }
}
