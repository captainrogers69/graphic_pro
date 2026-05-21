part of 'country_cubit.dart';

sealed class CountryState extends Equatable {
  const CountryState();
  @override
  List<Object?> get props => [];
}

final class CountryInitial extends CountryState {
  const CountryInitial();
}

final class CountryLoading extends CountryState {
  const CountryLoading();
}

final class CountryLoaded extends CountryState {
  const CountryLoaded(this.country);
  final Country country;
  @override
  List<Object?> get props => [country];
}

final class CountryError extends CountryState {
  const CountryError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
