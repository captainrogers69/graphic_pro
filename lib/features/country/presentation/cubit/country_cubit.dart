import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/result.dart';
import '../../domain/entities/country.dart';
import '../../domain/usecases/get_country.dart';

part 'country_state.dart';

class CountryCubit extends Cubit<CountryState> {
  CountryCubit(this._getCountry) : super(const CountryInitial());
  final GetCountry _getCountry;

  Future<void> fetch(String code) async {
    emit(const CountryLoading());
    final result = await _getCountry(code.toUpperCase());
    switch (result) {
      case Ok(:final value):
        emit(CountryLoaded(value));
      case Err(:final failure):
        emit(CountryError(failure.message));
    }
  }
}
