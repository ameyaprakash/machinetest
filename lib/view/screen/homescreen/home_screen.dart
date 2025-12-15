


import 'package:flutter/material.dart';
import 'package:sampleexam/view/services/weather_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "";
  bool isLoading = true;
  double? temperature;
  double? windSpeed;
  String description = "";

  final WeatherService _weatherService = WeatherService();
  final double latitude = 12.9716;
  final double longitude = 77.5946;

  @override
  void initState() {
    super.initState();
    loadUserName();
    loadWeather();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('username') ?? "";
    });
  }

  Future<void> loadWeather() async {
    try {
      final weather =
          await _weatherService.fetchWeather(latitude, longitude);

      setState(() {
        temperature = weather['temperature'];
        windSpeed = weather['windSpeed'];
        description =
            _weatherService.mapWeatherCode(weather['weatherCode']);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }
@override
Widget build(BuildContext context) {
  return Scaffold(
    floatingActionButton: FloatingActionButton(onPressed: (){
      
    },
      backgroundColor: Colors.yellow,
      foregroundColor: Colors.black,
      
      ),
    appBar: AppBar(
      title: Text("Welcome $userName"),
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: Colors.white,
    ),
    extendBodyBehindAppBar: true, 
    body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF00C6FF), 
            Color(0xFF0072FF), 
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            isLoading
                ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                : WeatherCard(
                    temperature: temperature ?? 0,
                    windSpeed: windSpeed ?? 0,
                    description: description,
                  ),
          ],
        ),
      ),
    ),
  );
}

  }


