import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/result.dart';
import '../../domain/entities/talent_search_result.dart';
import '../../domain/usecases/search_talent.dart';

part 'talent_state.dart';

class TalentCubit extends Cubit<TalentState> {
  TalentCubit(this._searchTalent) : super(const TalentInitial());
  final SearchTalent _searchTalent;

  Future<void> search(String query) async {
    emit(const TalentLoading());
    final result = await _searchTalent(query);
    switch (result) {
      case Ok(:final value):
        emit(TalentLoaded(value));
      case Err(:final failure):
        emit(TalentError(failure.message));
    }
  }
}
