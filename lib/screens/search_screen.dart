import 'package:flutter/material.dart';
import '../api_service.dart';

class SearchScreen extends StatefulWidget {
  final Function(double, double, String, String) onLocationSelected;

  const SearchScreen({Key? key, required this.onLocationSelected})
      : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _searchResults = [];
  bool _isLoading = false;

  void _performSearch(String query) async {
    if (query.length < 2) return;
    setState(() => _isLoading = true);
    final results = await _apiService.searchCity(query);
    setState(() {
      _searchResults = results;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              onSubmitted: _performSearch,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF1B1D2C),
                hintText: 'Search any global city...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          if (_isLoading) const CircularProgressIndicator(color: Colors.white),
          Expanded(
            child: ListView.builder(
              itemCount: _searchResults.length,
              padding: const EdgeInsets.only(bottom: 120), // Space for Nav bar
              itemBuilder: (context, index) {
                final place = _searchResults[index];
                return ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  leading: const Icon(Icons.location_on, color: Colors.white70),
                  title: Text(place['name'],
                      style:
                          const TextStyle(color: Colors.white, fontSize: 18)),
                  subtitle: Text(place['country'] ?? '',
                      style: const TextStyle(color: Colors.white54)),
                  onTap: () {
                    widget.onLocationSelected(
                      place['latitude'],
                      place['longitude'],
                      place['name'],
                      place['country'] ?? '',
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
