import 'package:flutter/material.dart';
import 'package:ujjwal_assignment/screen/home_screen.dart';
import 'package:ujjwal_assignment/screen/plant_details.dart';

void main() {
  runApp(const PlantApp());
}

class PlantApp extends StatelessWidget {
  const PlantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      routes: {'/plantDetails': (context) => PlantDetail()},
    );
  }
}
