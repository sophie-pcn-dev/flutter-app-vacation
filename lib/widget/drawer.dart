import 'package:flutter/material.dart';
import 'package:my_first_app/views/home/home.dart';
import 'package:my_first_app/views/trips/trips_view.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).primaryColor,
                  Theme.of(context).primaryColor.withValues(alpha: 0.5),
                ],
                begin: Alignment.topLeft,
              ),
            ),
            child: Text(
              "ApplicationTrip",
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Accueil'),
            onTap: () {
              Navigator.pushNamed(context, Home.routeName);
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.flight),
            title: Text('Mes Voyages'),
            onTap: () {
              Navigator.pushNamed(context, TripsView.routeName);
            },
          ),
        ],
      ),
    );
  }
}
