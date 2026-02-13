import 'package:flutter/material.dart';
// import 'package:my_first_app/models/activity_model.dart';
import 'package:my_first_app/providers/city_provider.dart';
import 'package:my_first_app/providers/trip_provider.dart';
import 'package:my_first_app/views/activity_form/activity_form.dart';
// import 'package:my_first_app/models/trip_model.dart';
import 'package:my_first_app/views/not_found/not_found.dart';
import 'package:my_first_app/views/city/city.dart';
import 'package:my_first_app/views/trip/trip_view.dart';
import 'package:my_first_app/views/trips/trips_view.dart';
import 'package:provider/provider.dart';
// import 'package:my_first_app/views/city/city.dart';
// import 'package:my_first_app/views/trip/trip_view.dart';

import 'views/home/home.dart';
// import 'views/trips/trips_view.dart';

void main() {
  runApp(MyApp());
}

//widget root
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final CityProvider cityProvider = CityProvider();
  final TripProvider tripProvider = TripProvider();

  @override
  void initState() {
    //peut pas être async donc utiliser le then et catchError car cette méthode vient du Stateful/stateless qui ne gère pas l'async
    cityProvider.fetchData();
    tripProvider.fetchData();
    super.initState();
  }

  // void addTrip(Trip trip) {
  //   setState(() {
  //     trips.add(trip);
  //   });
  // }

  //fonction build qui retourne un widget
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: cityProvider),
        ChangeNotifierProvider.value(value: tripProvider),
      ],

      child: MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
          textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.green)),
          appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(fontSize: 30, color: Colors.black),
          ),
          primarySwatch: Colors.red,
        ),
        debugShowCheckedModeBanner: false,
        home: Home(),
        routes: {
          '/home': (context) => Home(),
          CityView.routeName: (_) => CityView(),
          TripsView.routeName: (_) => TripsView(),
          TripView.routeName: (_) => TripView(),
          ActivityFormView.routeName: (_) => ActivityFormView()
        },

        // onGenerateRoute: (settings) {
        //   //récupération des infos de la route où on veut aller
        //   switch (settings.name) {
        //
        //     case TripsView.routeName:
        //       {
        //         return MaterialPageRoute(
        //           builder: (context) {
        //             return TripsView(trips: trips);
        //           },
        //         );
        //       }
        //     case TripView.routeName:
        //       {
        //         return MaterialPageRoute(
        //           builder: (context) {
        //             String? tripId =
        //                 (settings.arguments as Map<String, String>)['tripId'];
        //             String? cityName =
        //                 (settings.arguments as Map<String, String>)['cityName'];
        //             return TripView(
        //               trip: trips.firstWhere((trip) => trip.id == tripId),
        //               city: widget.cities.firstWhere(
        //                 (city) => city.name == cityName,
        //               ),
        //             );
        //           },
        //         );
        //       }
        //   }

        //   return null;
        // },
        onUnknownRoute: (_) =>
            MaterialPageRoute(builder: (_) => NotFound()), //page 404
        //home: City(),
      ),
    );
  }
}
