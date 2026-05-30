import 'package:covid_tracker/Model/world_states_model.dart';
import 'package:covid_tracker/Services/Utilities/app_url.dart';
import 'package:covid_tracker/Services/states_services.dart';
import 'package:covid_tracker/View/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../Services/Utilities/app_url.dart';

class CountriesListScreen extends StatefulWidget {
  const CountriesListScreen({Key? key}) : super(key: key);

  @override
  State<CountriesListScreen> createState() => _CountriesListScreenState();
}

class _CountriesListScreenState extends State<CountriesListScreen> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    StateServices stateServices = StateServices();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Search With Country Name',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50.0))),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: stateServices.countriesListApi(),
              builder: (context, snapshot) {

                if (!snapshot.hasData) {

                  return ListView.builder(
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade700,
                        highlightColor: Colors.grey.shade100,
                        child: Column(
                          children: [
                            ListTile(
                              title: Container(
                                height: 10,
                                width: 90,
                                color: Colors.white,
                              ),

                              subtitle: Container(
                                height: 10,
                                width: 90,
                                color: Colors.white,
                              ),

                              leading: Container(
                                height: 50,
                                width: 50,
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  );

                } else {

                  var countriesList = snapshot.data!;

                  return ListView.builder(
                    itemCount: countriesList.length,
                    itemBuilder: (context, index) {

                      String name = countriesList[index]['country'];

                      if (searchController.text.isEmpty ||
                          name.toLowerCase().contains(
                            searchController.text.toLowerCase(),
                          )) {

                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  image: countriesList[index]['countryInfo']['flag'],
                                  name: countriesList[index]['country'],
                                  totalCases: countriesList[index]['cases'],
                                  totalRecovered: countriesList[index]['recovered'],
                                  totalDeaths: countriesList[index]['deaths'],
                                  active: countriesList[index]['active'],
                                  test: countriesList[index]['tests'],
                                  todayRecovered: countriesList[index]['todayRecovered'],
                                  critical: countriesList[index]['critical'],
                                ),
                              ),
                            );
                          },

                          child: ListTile(
                            title: Text(
                              countriesList[index]['country'],
                            ),

                            subtitle: Text(
                              countriesList[index]['cases'].toString(),
                            ),

                            leading: Image.network(
                              countriesList[index]['countryInfo']['flag'],
                              width: 50,
                              height: 50,
                            ),
                          ),
                        );
                      }

                      return Container();
                    },
                  );
                }
              },
            ),
          )
        ],
      )),
    );
  }
}
