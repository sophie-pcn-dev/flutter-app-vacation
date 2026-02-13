import 'package:flutter/material.dart';
// import 'package:my_first_app/views/city/city.dart';
import '../../../models/city_model.dart';

class CityCard extends StatelessWidget {
  final City city;

  const CityCard({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,

      // ignore: sized_box_for_whitespace
      child:
          // ignore: sized_box_for_whitespace
          Container(
            height: 150,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Ink.image(
                  fit: BoxFit.cover,
                  image: NetworkImage(city.image),
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/city', arguments: city.name);
                    },
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Text(
                    city.name,
                    style: TextStyle(
                      fontSize: 35,
                      color: Colors.white,
                      backgroundColor: Colors.black45,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.star_border,
                              size: 40,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            city.name,
                            style: TextStyle(color: Colors.white, fontSize: 30),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
