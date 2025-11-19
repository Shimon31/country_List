import 'dart:convert';

import 'package:country_list/models/country.dart';
import 'package:http/http.dart' as http;

class CountryRepo {
  static const String _baseurl = 'http://countrylist.teamrabbil.com/api';
  static const String _countryListEndPoint = '/country-list';

  Future<List<Country>> getCountries() async {

    try {
      final response = await http.get(
        Uri.parse("$_baseurl$_countryListEndPoint"),
        headers: {"Content-Type": "application/json"},
      );


      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json)=> Country.fromJson(json)).toList();
      } else {
        throw Exception("Failed to Load Countries : ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to Load Countries : $e");
    }
  }
}
