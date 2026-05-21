import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/result.dart';
import '../../domain/entities/user_profile_result.dart';
import '../../domain/usecases/get_user_profile.dart';

part 'user_profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit(this._getProfile) : super(const UserProfileInitial());
  final GetUserProfile _getProfile;

  Future<void> fetch() async {
    emit(const UserProfileLoading());
    final result = await _getProfile();
    switch (result) {
      case Ok(:final value):
        emit(UserProfileLoaded(value));
      case Err(:final failure):
        emit(UserProfileError(failure.message));
    }
  }
}
