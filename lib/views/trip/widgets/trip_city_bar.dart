import 'package:flutter/material.dart';
import 'package:my_first_app/models/city_model.dart';

class TripCityBar extends StatelessWidget {
  final City city;
  

  const TripCityBar({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(fit: StackFit.expand,
      alignment: Alignment.center,
      children: [Image.network(city.image, fit : BoxFit.cover), 
      // ignore: avoid_unnecessary_containers
      Container(
        color: Colors.black38,
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
        child: Column(
        children: [
          Row(children: [IconButton(icon: Icon(Icons.arrow_back, size: 30, color: Colors.white,), 
          onPressed: () => Navigator.pop(context),),
          ]
          ),
          Expanded(child: Center(child: Text(city.name, style:TextStyle(fontSize: 30, color: Colors.white)), ),)
      ]
      )
      )
      ]
      ,)
    );
  }
}
