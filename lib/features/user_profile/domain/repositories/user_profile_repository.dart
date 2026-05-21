import '../../../../core/result.dart';
import '../entities/user_profile_result.dart';

abstract interface class UserProfileRepository {
  Future<Result<UserProfileResult, Failure>> getProfile();
}
