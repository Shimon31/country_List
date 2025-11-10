import 'dart:async';

import 'package:country_list/blocks/country_event.dart';
import 'package:country_list/blocks/country_state.dart';
import 'package:country_list/repositories/country_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepo _countryRepo;

  CountryBloc({required CountryRepo countryRepo})
    : _countryRepo = countryRepo,
      super(CountryInitial()) {
    on<FetchCountries>(_onFetchCountries);
  }

  Future<void> _onFetchCountries(
    FetchCountries event,
    Emitter<CountryState> emit,
  ) async {
    emit(CountryLoading());

    try {
      final countries = await _countryRepo.getCountries();
      emit(CountrySuccess(countries));
    } catch (e) {
      emit(CountryError(e.toString()));
    }
  }
}
