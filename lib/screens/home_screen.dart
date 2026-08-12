import 'package:flutter/material.dart';
import '../api_service.dart';
import '../widgets/hourly_forecast_card.dart';

class HomeScreen extends StatelessWidget {
  final Map<String, dynamic> weatherData;
  final String cityName;
  final String countryName;
  final VoidCallback onRefresh;

  const HomeScreen({
    Key? key,
    required this.weatherData,
    required this.cityName,
    required this.countryName,
    required this.onRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final current = weatherData['current'];
    final hourly = weatherData['hourly'];
    final temp = current['temperature_2m'].round().toString();
    final windSpeed = current['wind_speed_10m'].round().toString();
    final humidity = current['relative_humidity_2m'].toString();
    final condition = ApiService().getWeatherCondition(current['weather_code']);

    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      color: Colors.black,
      backgroundColor: Colors.white,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120), // Space for nav bar
        child: Stack(
          children: [
            Positioned(
              top: 150,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xFFD67C43).withOpacity(0.25),
                          blurRadius: 100,
                          spreadRadius: 30)
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.sort, color: Colors.white, size: 28),
                        IconButton(
                            icon:
                                const Icon(Icons.refresh, color: Colors.white),
                            onPressed: onRefresh),
                      ],
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                            text: '$cityName, ',
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        TextSpan(
                            text: countryName,
                            style: const TextStyle(
                                fontSize: 22, color: Colors.white70)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Image.asset('assets/images/main_weather.png',
                      height: 180,
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.cloudy_snowing,
                          size: 140,
                          color: Colors.white)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$temp°',
                          style: const TextStyle(
                              fontSize: 84,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1)),
                      const Padding(
                          padding: EdgeInsets.only(top: 15.0),
                          child: Text('c',
                              style: TextStyle(
                                  fontSize: 30, color: Colors.white))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(condition,
                      style:
                          const TextStyle(fontSize: 18, color: Colors.white70)),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStat(Icons.air, '${windSpeed}km/h'),
                        _buildStat(Icons.water_drop_outlined, '$humidity%'),
                        _buildStat(Icons.umbrella_outlined,
                            '${current['precipitation']}mm'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      children: const [
                        Icon(Icons.access_time,
                            color: Colors.white70, size: 20),
                        SizedBox(width: 8),
                        Text('Hourly Forecast',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 140,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      physics: const BouncingScrollPhysics(),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        int hTemp = hourly['temperature_2m'][index].round();
                        List<String> times = [
                          'Now',
                          'In 1 hr',
                          'In 2 hrs',
                          'In 3 hrs'
                        ];
                        List<String> icons = [
                          'icon_now.png',
                          'icon_5pm.png',
                          'icon_6pm.png',
                          'icon_7pm.png'
                        ];
                        return HourlyForecastCard(
                          time: times[index],
                          temperature: hTemp.toString(),
                          imagePath: 'assets/images/${icons[index]}',
                          isActive: index == 0,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 22),
        const SizedBox(width: 6),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 15)),
      ],
    );
  }
}
