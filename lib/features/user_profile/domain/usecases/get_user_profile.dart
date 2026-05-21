import '../../../../core/result.dart';
import '../entities/user_profile_result.dart';
import '../repositories/user_profile_repository.dart';

class GetUserProfile {
  const GetUserProfile(this._repository);
  final UserProfileRepository _repository;

  Future<Result<UserProfileResult, Failure>> call() =>
      _repository.getProfile();
}
