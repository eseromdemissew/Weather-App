import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  final Map<String, dynamic> weatherData;
  const AlertsScreen({Key? key, required this.weatherData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final current = weatherData['current'];
    final windSpeed = current['wind_speed_10m'];
    final temp = current['temperature_2m'];
    final rain = current['precipitation'];

    List<Widget> activeAlerts = [];

    if (windSpeed > 15.0)
      activeAlerts.add(_buildAlertCard(
          Icons.air,
          'High Wind Advisory',
          'Wind speeds are elevated at ${windSpeed}km/h. Secure loose objects.',
          Colors.orange));
    if (temp > 32.0)
      activeAlerts.add(_buildAlertCard(Icons.thermostat, 'Heat Advisory',
          'Temperatures are very high ($temp°C). Stay hydrated.', Colors.red));
    if (rain > 0.0)
      activeAlerts.add(_buildAlertCard(Icons.water_drop, 'Precipitation Alert',
          'Rain is expected. Drive safely on wet roads.', Colors.blue));
    if (activeAlerts.isEmpty)
      activeAlerts.add(_buildAlertCard(Icons.check_circle_outline, 'All Clear',
          'No active weather alerts for your area today.', Colors.green));

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24).copyWith(bottom: 120),
        children: [
          const Text('Local Weather Alerts',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          ...activeAlerts,
        ],
      ),
    );
  }

  Widget _buildAlertCard(IconData icon, String title, String msg, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1D2C),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.5), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: color.withOpacity(0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(msg,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
