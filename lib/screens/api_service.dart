// api_service.dart
import 'package:http/http.dart' as http;
import 'dart:convert';

// Geocode Place using Nominatim API (get latitude and longitude from address)
Future<Map<String, dynamic>> geocodePlace(String query) async {
  final String url = 'https://nominatim.openstreetmap.org/search?q=$query&format=json';

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final List<dynamic> results = json.decode(response.body);

    if (results.isNotEmpty) {
      final location = results[0];
      final latitude = location['lat'];
      final longitude = location['lon'];

      return {'lat': latitude, 'lon': longitude};
    } else {
      throw Exception('No results found');
    }
  } else {
    throw Exception('Error fetching location');
  }
}

// Fetch Restaurants Near Coordinates using Overpass API
Future<List<Map<String, dynamic>>> fetchRestaurants(double lat, double lon) async {
  final String overpassUrl = 'https://overpass-api.de/api/interpreter';
  final String query = '''
  [out:json];
  (
    node["amenity"="restaurant"](around:5000, $lat, $lon);
    way["amenity"="restaurant"](around:5000, $lat, $lon);
    relation["amenity"="restaurant"](around:5000, $lat, $lon);
  );
  out body;
  ''';

  final response = await http.post(
    Uri.parse(overpassUrl),
    body: query.replaceAll('\$lat', lat.toString()).replaceAll('\$lon', lon.toString()),
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = json.decode(response.body);
    final List<dynamic> elements = data['elements'];

    List<Map<String, dynamic>> restaurants = [];
    for (var element in elements) {
      if (element['type'] == 'node') {
        restaurants.add({
          'name': element['tags']?['name'] ?? 'Unknown',
          'lat': element['lat'],
          'lon': element['lon'],
        });
      }
    }

    return restaurants;
  } else {
    throw Exception('Error fetching restaurants');
  }
}
