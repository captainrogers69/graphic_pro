import '../../../../core/result.dart';
import '../../domain/entities/user_profile_result.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../datasources/user_profile_remote_data_source.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  const UserProfileRepositoryImpl(this._dataSource);
  final UserProfileRemoteDataSource _dataSource;

  @override
  Future<Result<UserProfileResult, Failure>> getProfile() =>
      _dataSource.getProfile();
}
