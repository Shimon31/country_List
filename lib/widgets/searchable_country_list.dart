import 'package:country_list/blocks/country_bloc.dart';
import 'package:country_list/blocks/country_state.dart';
import 'package:country_list/models/country.dart';
import 'package:country_list/widgets/country_list_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as context;

import '../blocks/country_event.dart';

class SearchableCountryList extends StatelessWidget {
  const SearchableCountryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      Expanded(child: BlocBuilder<CountryBloc,CountryState>(builder: (context,state){
        if(state is CountryLoading){
          return const Center(child:  CircularProgressIndicator(),);
        }else if(state is CountrySuccess){
          return _buildCountryList(state.countries);
        }else if(state is CountryError){
          return _buildErrorWidget(state.message,context);
        }
        else{
          return const Center(child: Text("No Countries Loaded"),);
        }
      }))
      ],
    );
  }


  Widget _buildCountryList(List<Country>countries){
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
    itemCount: countries.length,
        itemBuilder: (context,index){
      final country = countries[index];
      return CountryListItem(country: country);
        });
  }

  Widget _buildErrorWidget(String message,BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
          const SizedBox(height: 16),
          Text(
            'Error loading countries',
            style: TextStyle(fontSize: 18, color: Colors.red[600]),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<CountryBloc>().add(const FetchCountries());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

}
