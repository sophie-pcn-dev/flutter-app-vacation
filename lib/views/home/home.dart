import 'package:flutter/material.dart';
import 'package:my_first_app/models/city_model.dart';
import 'package:my_first_app/providers/city_provider.dart';
import 'package:my_first_app/widget/app_loader.dart';
import 'package:my_first_app/widget/ask_modal.dart';
import 'package:my_first_app/widget/drawer.dart';
import 'package:provider/provider.dart';
import 'widgets/city_card.dart';

class Home extends StatefulWidget {
  static const String routeName = '/home';

  const Home({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      setState(() {
        //valeur de searchController
      });
    });
  }

  @override
  void dispose() {
    searchController
        .dispose(); //libère les ressources quand le widget Home<State> est détruit
    super.dispose();
  }

  Future<String?> openModal(BuildContext context) {
    return askModal(context, "Veux-tu quelque chose ?");
  }

  @override
  Widget build(BuildContext context) {
    CityProvider cityProvider = Provider.of<CityProvider>(context);
    List<City> filteredCities = cityProvider.getFilteredCities(
      searchController.text,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Trip'),
        actions: const [Icon(Icons.more_vert)],
      ),
      drawer: AppDrawer(),

      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 10),
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Rechercher une ville',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onSubmitted: (value) {
                      setState(() {});
                    },
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: () {
                    setState(() => searchController.clear());
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(30),
              // ignore: prefer_is_empty
              child: RefreshIndicator(
                onRefresh: Provider.of<CityProvider>(context).fetchData,
                // ignore: prefer_is_empty
                child: cityProvider.isLoading
                    // ignore: prefer_is_empty
                    ? AppLoader()
                    // ignore: prefer_is_empty
                    : filteredCities.length > 0
                    ? ListView.builder(
                        itemCount: filteredCities.length,
                        itemBuilder: (_, i) => CityCard(
                          city: filteredCities[i],

                          // ignore: unnecessary_to_list_in_spreads
                        ),
                      )
                    : Text('Aucun résultat'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
