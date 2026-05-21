class Talent {
  const Talent({
    required this.connectionStatus,
    required this.conversationId,
    required this.distanceKm,
    required this.firstName,
    required this.id,
    required this.isConnected,
    required this.isOpenToConnect,
    required this.isPremium,
    required this.lastName,
    required this.preference,
    required this.primarySkills,
    required this.profilePicture,
    required this.profileUsername,
    required this.requestId,
    required this.totalLikes,
    required this.totalProfileViews,
    required this.totalReviews,
    required this.userId,
  });

  final String connectionStatus;
  final String conversationId;
  final double distanceKm;
  final String firstName;
  final String id;
  final bool isConnected;
  final bool isOpenToConnect;
  final bool isPremium;
  final String lastName;
  final String preference;
  final List<String> primarySkills;
  final String profilePicture;
  final String profileUsername;
  final String requestId;
  final int totalLikes;
  final int totalProfileViews;
  final int totalReviews;
  final String userId;
}
