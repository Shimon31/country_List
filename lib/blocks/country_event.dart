import 'package:equatable/equatable.dart';

class CountryEvent extends Equatable{

  const CountryEvent();

  @override
  List<Object?> get props => [];

}

class FetchCountries extends CountryEvent{
  const FetchCountries();
}