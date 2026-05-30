import 'dart:convert';
import 'package:covid_tracker/Services/Utilities/app_url.dart';
import 'package:http/http.dart' as http;

import 'package:covid_tracker/Model/world_states_model.dart';

import 'package:covid_tracker/View/world_states.dart';

class StateServices{

  Future<WorldStatesModel> fetchWorldStatesRecords() async{

    final response = await http.get(Uri.parse(AppUrl.worldStatesApi));

    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      return WorldStatesModel.fromJson(data);
    }else{
      throw Exception('Error');
    }
  }

  Future<List<dynamic>> countriesListApi() async {

    final response = await http.get(
      Uri.parse(AppUrl.countriesList),
    );

    if (response.statusCode == 200) {

      var data = jsonDecode(response.body);

      return data;
    }

    throw Exception('Error');
  }
}