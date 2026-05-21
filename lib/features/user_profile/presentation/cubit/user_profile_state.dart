part of 'user_profile_cubit.dart';

sealed class UserProfileState extends Equatable {
  const UserProfileState();
  @override
  List<Object?> get props => [];
}

final class UserProfileInitial extends UserProfileState {
  const UserProfileInitial();
}

final class UserProfileLoading extends UserProfileState {
  const UserProfileLoading();
}

final class UserProfileLoaded extends UserProfileState {
  const UserProfileLoaded(this.result);
  final UserProfileResult result;
  @override
  List<Object?> get props => [result];
}

final class UserProfileError extends UserProfileState {
  const UserProfileError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
