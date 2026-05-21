import 'user_profile.dart';

class UserProfileResult {
  const UserProfileResult({
    required this.message,
    required this.status,
    required this.data,
  });

  final String message;
  final String status;
  final UserProfile data;
}
