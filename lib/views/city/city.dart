import 'package:flutter/material.dart';
import 'package:my_first_app/models/city_model.dart';
import 'package:my_first_app/providers/city_provider.dart';
import 'package:my_first_app/providers/trip_provider.dart';
import 'package:my_first_app/views/home/home.dart';
import 'package:my_first_app/widget/drawer.dart';
import 'package:my_first_app/views/city/widgets/trip_activity_list.dart';
import 'package:provider/provider.dart';
import '../../models/trip_model.dart';

import './widgets/activity_list.dart';
import 'package:my_first_app/views/city/widgets/trip_overview.dart';
import '../../models/activity_model.dart';

class CityView extends StatefulWidget {
  static const String routeName = '/city';

  const CityView({super.key});

  // partie immutable

  Flex showContext({
    required BuildContext context,
    required List<Widget> children,
  }) {
    var orientation = MediaQuery.of(context).orientation;

    if (orientation == Orientation.landscape) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      );
    } else {
      return Column(children: children);
    }
  }

  @override
  State<CityView> createState() {
    return _CityState();
  }
}

class _CityState extends State<CityView> with WidgetsBindingObserver {
  Trip? mytrip;
  late int index;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    index = 0;
    mytrip = Trip(city: "", activities: [], date: null);
  }

  double get amount {
    return mytrip!.activities.fold(0.0, (prev, element) {
      return prev + element.price;
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint(state.toString());
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  void setDate() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    ).then((newDate) {
      if (newDate != null) {
        setState(() {
          mytrip!.date = newDate;
        });
      }
    });
  }

  void switchIndex(int newIndex) {
    setState(() {
      index = newIndex;
    });
  }

  void toggleActivity(Activity activity) {
    setState(() {
      mytrip!.activities.contains(activity)
          ? mytrip!.activities.remove(activity)
          : mytrip!.activities.add(activity);
    });
  }

  void deleteTripActivity(Activity activity) {
    setState(() {
      mytrip!.activities.remove(activity);
    });
  }

  void saveTrip(String cityName) async {
    final result = await showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text('Voulez-vous sauvegarder ? '),
          children: [
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      'cancel',
                    ); //valeur récupérer dans then
                  },
                  child: Text('annuler'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, 'save');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                  child: Text(
                    'sauvegarder',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (mytrip!.date == null) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            content: Text("Vous n'avez pas entré de date"),
            actions: [
              ElevatedButton(
                child: Text('ok'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          );
        },
      );
    } else if (result == 'save') {
      if (mounted) {
        mytrip!.city = cityName;
        Provider.of<TripProvider>(context, listen: false).addTrip(mytrip!);
        // widget.addTrip(mytrip);
        // ignore: use_build_context_synchronously
        Navigator.pushNamed(context, Home.routeName);
      }
    }
  }

  //mutable
  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route == null || route.settings.arguments == null) {
      return const SizedBox();
    }

    final String cityName = route.settings.arguments as String;
    City city = Provider.of<CityProvider>(context).getCityByName(cityName);

    return Scaffold(
      appBar: AppBar(title: Text('Organisation voyage'), 
      actions : [
        IconButton(onPressed: () => Navigator.pushNamed(context, '/activity-form', arguments : cityName), icon: Icon(Icons.add))
      ]),
     
      drawer: AppDrawer(),
      body: Container(
        child: widget.showContext(
          context: context,
          children: [
            TripOverview(
              mytrip: mytrip!,
              setDate: setDate,
              cityName: city.name,
              amount: amount,
            ),
            Expanded(
              child: index == 0
                  ? ActivityList(
                      activities: city.activities,
                      selectedActivities: mytrip!.activities,
                      toggleActivity: toggleActivity,
                    )
                  : TripActivityList(
                      activities: mytrip!.activities,
                      deleteTripActivity: deleteTripActivity,
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          saveTrip(city.name);
        },
        child: Icon(Icons.forward),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Decouverte'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Decouverte'),
        ],
        onTap: switchIndex,
      ),
    );
  }
}
