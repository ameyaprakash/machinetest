import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final double temperature;
  final double windSpeed;
  final String description;

  const WeatherCard({
    super.key,
    required this.temperature,
    required this.windSpeed,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Current Weather",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "$temperature °C",
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 8),
            Text("Wind Speed: $windSpeed km/h"),
          ],
        ),
      ),
    );
  }
}
