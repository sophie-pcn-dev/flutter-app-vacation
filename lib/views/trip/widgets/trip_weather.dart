import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; //en objet http
import 'dart:convert';

import 'package:my_first_app/widget/app_loader.dart'; //parser en JSON

class TripWeather extends StatelessWidget {

  final String cityName;
  final String hostBase = 'https://api.openweathermap.org/data/2.5/weather?q=';
  final String apiKey = '&appid=f56ca9829b1ada28c35727b26a8a0b8b';

  
  

  const TripWeather({super.key, required this.cityName});

  String get query => '$hostBase$cityName$apiKey';

  Future<String> get getWeather {
    return http.get(Uri.parse(query)).then((http.Response response){
      Map<String, dynamic> body = json.decode(response.body);
      return body ['weather'] [0] ['icon'] as String;

    }).catchError((e) => 'Error');
  }

  String getIconUrl(String iconName){
    return 'https://openweathermap.org/img/wn/$iconName@2x.png';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getWeather,
      builder: (_, snapshot){
        if (snapshot.hasError){
          return Text('error');
        } else if (snapshot.hasData) {
            final icon = snapshot.data!;
          return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5), 
          child : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [Text('Meteo', style : TextStyle(fontSize: 30)), 
            Image.network( getIconUrl(icon), width: 50, height: 50,)],)
            );

        }else {
          return AppLoader();
        }
      }
    );
  }
}