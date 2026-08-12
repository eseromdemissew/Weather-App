import 'dart:ui';
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'widgets/hourly_forecast_card.dart';

class WeatherScreen extends StatelessWidget {
  final Map<String, dynamic> weatherData;
  final String cityName;
  final String countryName;
  final VoidCallback onRefresh;

  const WeatherScreen({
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
      color: const Color(0xFFFF8A00),
      backgroundColor: const Color(0xFF0C0D14),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        child: Stack(
          children: [
            // Ambient Sun Glow Background Accent
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF8A00).withOpacity(0.35),
                        blurRadius: 120,
                        spreadRadius: 40,
                      )
                    ],
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  // Top Navigation Header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.menu_rounded,
                            color: Colors.white, size: 28),
                        IconButton(
                          icon: const Icon(Icons.refresh_rounded,
                              color: Colors.white, size: 28),
                          onPressed: onRefresh,
                        ),
                      ],
                    ),
                  ),

                  // Location Title
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '$cityName, ',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        TextSpan(
                          text: countryName,
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Hero Weather Illustration
                  Image.asset(
                    'assets/images/main_weather.png',
                    height: 190,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.wb_sunny_rounded,
                      size: 150,
                      color: Color(0xFFFF8A00),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // 3D Temperature Display
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$temp°',
                        style: TextStyle(
                          fontSize: 90,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 0.95,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.8),
                              offset: const Offset(3, 5),
                              blurRadius: 10,
                            ),
                            const Shadow(
                              color: Color(0xFFFF8A00),
                              offset: Offset(0, 0),
                              blurRadius: 30,
                            ),
                          ],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 15.0),
                        child: Text(
                          'c',
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white70,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    condition,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white.withOpacity(0.85),
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 35),

                  // Glassmorphic Weather Stats Bar
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0C0D14).withOpacity(0.5),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.15),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStat(Icons.air_rounded, '${windSpeed}km/h'),
                              _buildStat(
                                  Icons.water_drop_rounded, '$humidity%'),
                              _buildStat(Icons.umbrella_rounded,
                                  '${current['precipitation']}mm'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Hourly Section Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      children: const [
                        Icon(Icons.access_time_filled_rounded,
                            color: Color(0xFFFF8A00), size: 22),
                        SizedBox(width: 10),
                        Text(
                          'Hourly Forecast',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Hourly Forecast List with Larger Cards
                  SizedBox(
                    height: 155,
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
        Icon(icon, color: const Color(0xFFFF8A00), size: 22),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
