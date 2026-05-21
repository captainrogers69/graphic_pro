import '../../domain/entities/talent.dart';
import '../../graphql/queries.graphql.dart';

class TalentModel extends Talent {
  const TalentModel({
    required super.connectionStatus,
    required super.conversationId,
    required super.distanceKm,
    required super.firstName,
    required super.id,
    required super.isConnected,
    required super.isOpenToConnect,
    required super.isPremium,
    required super.lastName,
    required super.preference,
    required super.primarySkills,
    required super.profilePicture,
    required super.profileUsername,
    required super.requestId,
    required super.totalLikes,
    required super.totalProfileViews,
    required super.totalReviews,
    required super.userId,
  });

  factory TalentModel.fromGql(Mutation$TalentSearch$talentSearch$data g) {
    return TalentModel(
      connectionStatus: g.connection_status,
      conversationId: g.conversation_id,
      distanceKm: g.distance_km,
      firstName: g.first_name,
      id: g.id,
      isConnected: g.is_connected,
      isOpenToConnect: g.is_open_to_connect,
      isPremium: g.is_premium,
      lastName: g.last_name,
      preference: g.preference,
      primarySkills: g.primary_skills,
      profilePicture: g.profile_picture,
      profileUsername: g.profile_username,
      requestId: g.request_id,
      totalLikes: g.total_likes,
      totalProfileViews: g.total_profile_views,
      totalReviews: g.total_reviews,
      userId: g.user_id,
    );
  }
}
