import 'package:flutter/material.dart';
import 'api_service.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/map_screen.dart';
import 'widgets/bottom_nav_bar.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF13141C),
        fontFamily: 'Roboto',
      ),
      home: const RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({Key? key}) : super(key: key);
  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;
  final ApiService _apiService = ApiService();

  // Starting location: Addis Ababa, Ethiopia
  double _lat = 8.9806;
  double _lon = 38.7578;
  String _cityName = 'Addis Ababa';
  String _countryName = 'Ethiopia';

  Map<String, dynamic>? _weatherData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    try {
      final data = await _apiService.fetchWeather(_lat, _lon);
      setState(() {
        _weatherData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _onLocationSelected(
      double lat, double lon, String city, String country) {
    setState(() {
      _lat = lat;
      _lon = lon;
      _cityName = city;
      _countryName = country;
      _currentIndex = 0; // Snap back to Home
    });
    _fetchData();
  }

  @override
  Widget build(BuildContext context) {
    // Generate active screen dynamically
    Widget getActiveScreen() {
      if (_isLoading) {
        return const Center(
            child: CircularProgressIndicator(color: Colors.white));
      }
      if (_weatherData == null) {
        return const Center(
            child: Text("Error fetching data.",
                style: TextStyle(color: Colors.white)));
      }

      switch (_currentIndex) {
        case 0:
          return HomeScreen(
            weatherData: _weatherData!,
            cityName: _cityName,
            countryName: _countryName,
            onRefresh: _fetchData,
          );
        case 1:
          return SearchScreen(onLocationSelected: _onLocationSelected);
        case 2:
          return AlertsScreen(weatherData: _weatherData!);
        case 3:
          return const MapScreen();
        default:
          return const SizedBox();
      }
    }

    return Scaffold(
      extendBody: true, // Crucial for floating nav bar effect
      body: Stack(
        children: [
          getActiveScreen(),
          // Floating White Nav Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomBottomNavBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
          )
        ],
      ),
    );
  }
}
