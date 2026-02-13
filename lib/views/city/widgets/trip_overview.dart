import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/trip_model.dart';

class TripOverview extends StatelessWidget {
  final VoidCallback setDate;
  final Trip mytrip;
  final String cityName;
  
  final double amount;

  const TripOverview({
    super.key,
    required this.setDate,
    required this.mytrip,
    required this.cityName,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    var orientation = MediaQuery.of(context).orientation;
    var size = MediaQuery.of(context).size;

    return Container(
      height: 200,
      width: orientation == Orientation.landscape
          ? size.width * 0.5
          : size.width,
      color: Colors.white,
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cityName,
            style: TextStyle(
              fontSize: 25,
              decoration: TextDecoration.underline,
            ),
          ),
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: Text(
                  mytrip.date == null
                      ? 'Choisissez une date'
                      : DateFormat("d/MM/y").format(mytrip.date!),
                ),
              ),
              ElevatedButton(
                onPressed: setDate,
                child: Text('Selectionner une date'),
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(child: Text('Montant /personne : $amount €')),
              Text(' $amount €'),
            ],
          ),
        ],
      ),
    );
  }
}
