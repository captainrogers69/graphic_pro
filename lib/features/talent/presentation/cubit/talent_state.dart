part of 'talent_cubit.dart';

sealed class TalentState extends Equatable {
  const TalentState();
  @override
  List<Object?> get props => [];
}

final class TalentInitial extends TalentState {
  const TalentInitial();
}

final class TalentLoading extends TalentState {
  const TalentLoading();
}

final class TalentLoaded extends TalentState {
  const TalentLoaded(this.result);
  final TalentSearchResult result;
  @override
  List<Object?> get props => [result];
}

final class TalentError extends TalentState {
  const TalentError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
