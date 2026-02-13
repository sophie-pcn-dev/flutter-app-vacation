// ignore_for_file: prefer_is_empty

import 'package:flutter/material.dart';
import 'package:my_first_app/providers/trip_provider.dart';
import 'package:my_first_app/widget/app_loader.dart';
import 'package:my_first_app/widget/drawer.dart';
import 'package:my_first_app/widget/trip_list.dart';
import 'package:provider/provider.dart';

class TripsView extends StatelessWidget {
  static const String routeName = '/trips';

  const TripsView({super.key});
  
  @override
  Widget build(BuildContext context) {
    TripProvider tripProvider = Provider.of<TripProvider>(context);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Mes voyages'),
          bottom: TabBar(tabs: [Tab(text: 'A venir'), Tab(text: 'Passés')])
          ),
        
        drawer: AppDrawer(),
        body: 
        tripProvider.isLoading != true ? tripProvider.trips.length > 0 ? TabBarView(children: 
        
        [TripList(trips: tripProvider.trips.where((trip) => DateTime.now().isBefore(trip.date!)).toList()), 
        TripList(trips: tripProvider.trips.where((trip) => DateTime.now().isAfter(trip.date!)).toList())]) 
        : Container(alignment: Alignment.center, child: Text('Aucun voyage pour le moment'),)  : AppLoader()
        
      ),
    );
  }
}
