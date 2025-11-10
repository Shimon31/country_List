import 'package:country_list/blocks/country_bloc.dart';
import 'package:country_list/blocks/country_event.dart';
import 'package:country_list/repositories/country_repo.dart';
import 'package:country_list/widgets/searchable_country_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryList extends StatelessWidget {
  const CountryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return CountryBloc(countryRepo: CountryRepo())..add(FetchCountries());
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: Text(
            "Country List",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,

            ),
          ),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        body: SafeArea(child:SearchableCountryList() ),
      ),
    );
  }
}
