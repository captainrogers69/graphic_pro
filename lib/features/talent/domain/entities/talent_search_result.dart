import 'talent.dart';

class TalentSearchResult {
  const TalentSearchResult({
    required this.message,
    required this.status,
    required this.data,
  });

  final String message;
  final String status;
  final List<Talent> data;
}
