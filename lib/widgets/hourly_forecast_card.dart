import 'package:flutter/material.dart';

class HourlyForecastCard extends StatelessWidget {
  final String time;
  final String temperature;
  final String imagePath;
  final bool isActive;

  const HourlyForecastCard({
    Key? key,
    required this.time,
    required this.temperature,
    required this.imagePath,
    this.isActive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF27293E) : const Color(0xFF1B1D2C),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isActive ? Colors.white24 : Colors.transparent,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            height: 38,
            errorBuilder: (_, __, ___) => Icon(
              isActive ? Icons.wb_sunny : Icons.cloud,
              color: Colors.white70,
              size: 28,
            ),
          ),
          const SizedBox(height: 12),
          Text(time,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 4),
          Text('$temperature°',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
