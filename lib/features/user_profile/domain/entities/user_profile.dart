class UserProfile {
  const UserProfile({
    required this.accessToken,
    required this.activeRole,
    required this.alreadyExists,
    required this.dob,
    required this.email,
    required this.firstName,
    required this.gender,
    required this.hasParticipatedSurvey,
    required this.id,
    required this.isBusiness,
    required this.isBusinessProfileVerified,
    required this.isEmailVerified,
    required this.isMobileVerified,
    required this.isProfileCreated,
    required this.isTalent,
    required this.isTalentVerified,
    required this.lastName,
    required this.participationStatus,
    required this.phoneNumber,
    required this.profilePictureUrl,
    required this.profileUsername,
    required this.refreshToken,
    required this.secondaryRoles,
    required this.termsConditions,
    required this.userRole,
  });

  final String accessToken;
  final String activeRole;
  final bool alreadyExists;
  final String dob;
  final String email;
  final String firstName;
  final String gender;
  final bool hasParticipatedSurvey;
  final String id;
  final bool isBusiness;
  final bool isBusinessProfileVerified;
  final bool isEmailVerified;
  final bool isMobileVerified;
  final bool isProfileCreated;
  final bool isTalent;
  final bool isTalentVerified;
  final String lastName;
  final String participationStatus;
  final String phoneNumber;
  final String profilePictureUrl;
  final String profileUsername;
  final String refreshToken;
  final List<String> secondaryRoles;
  final bool termsConditions;
  final String userRole;
}
