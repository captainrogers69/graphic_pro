import '../../domain/entities/user_profile.dart';
import '../../graphql/queries.graphql.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.accessToken,
    required super.activeRole,
    required super.alreadyExists,
    required super.dob,
    required super.email,
    required super.firstName,
    required super.gender,
    required super.hasParticipatedSurvey,
    required super.id,
    required super.isBusiness,
    required super.isBusinessProfileVerified,
    required super.isEmailVerified,
    required super.isMobileVerified,
    required super.isProfileCreated,
    required super.isTalent,
    required super.isTalentVerified,
    required super.lastName,
    required super.participationStatus,
    required super.phoneNumber,
    required super.profilePictureUrl,
    required super.profileUsername,
    required super.refreshToken,
    required super.secondaryRoles,
    required super.termsConditions,
    required super.userRole,
  });

  factory UserProfileModel.fromGql(
      Query$GetUserProfile$GetUserProfile$data g) {
    return UserProfileModel(
      accessToken: g.access_token,
      activeRole: g.active_role,
      alreadyExists: g.already_exists,
      dob: g.dob,
      email: g.email,
      firstName: g.first_name,
      gender: g.gender,
      hasParticipatedSurvey: g.has_participated_survey,
      id: g.id,
      isBusiness: g.is_business,
      isBusinessProfileVerified: g.is_business_profile_verified,
      isEmailVerified: g.is_email_verified,
      isMobileVerified: g.is_mobile_verified,
      isProfileCreated: g.is_profile_created,
      isTalent: g.is_talent,
      isTalentVerified: g.is_talent_verified,
      lastName: g.last_name,
      participationStatus: g.participation_status,
      phoneNumber: g.phone_number,
      profilePictureUrl: g.profile_picture_url,
      profileUsername: g.profile_username,
      refreshToken: g.refresh_token,
      secondaryRoles: g.secondary_roles,
      termsConditions: g.terms_conditions,
      userRole: g.user_role,
    );
  }
}
