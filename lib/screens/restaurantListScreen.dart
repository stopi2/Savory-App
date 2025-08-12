import 'package:flutter/material.dart';

class RestaurantListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> restaurants = [
    {'name': 'Restaurant A', 'address': '123 Main St', 'priceRange': '\$10 - \$20'},
    {'name': 'Restaurant B', 'address': '456 Elm St', 'priceRange': '\$20 - \$40'},
    {'name': 'Restaurant C', 'address': '789 Oak St', 'priceRange': '\$30 - \$50'},
    // Add more restaurants here
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurants List'),
        backgroundColor: Colors.pink[50],
        iconTheme: IconThemeData(color: Colors.pink[700]),
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: ListTile(
              title: Text(restaurant['name']),
              subtitle: Text('${restaurant['address']}\nPrice Range: ${restaurant['priceRange']}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
