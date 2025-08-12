import 'package:flutter/material.dart';
import 'restaurantListScreen.dart'; // Import the new restaurant list screen

class PriceRangeScreen extends StatefulWidget {
  final List<String> selectedAllergies;

  PriceRangeScreen({required this.selectedAllergies});

  @override
  _PriceRangeScreenState createState() => _PriceRangeScreenState();
}

class _PriceRangeScreenState extends State<PriceRangeScreen> {
  double _currentPriceRange = 0.0; // Default value for the slider
  String _priceRangeLabel = '\$10 - \$20'; // Default label for the price range
  String _selectedCardRange = '\$10 - \$20'; // Default selected range

  final List<String> _predefinedRanges = [
    '\$5 - \$10',
    '\$10 - \$20',
    '\$20 - \$30',
    '\$30 - \$40',
    '\$40 - \$50'
  ];

  @override
  void initState() {
    super.initState();
  }

  // Function to convert the slider value to a numeric price range
  String _getPriceRangeLabel(double value) {
    double minValue = 10.0; // Minimum price value
    double maxValue = 100.0; // Maximum price value
    double rangeValue = minValue + (value * (maxValue - minValue)); // Calculate the price based on slider value

    int lowerRange = (rangeValue).toInt(); // Convert to lower range (rounded down)
    int upperRange = (rangeValue + 10).toInt(); // Convert to upper range (rounded up)

    return '\$$lowerRange - \$$upperRange'; // Add dollar sign in front of numbers
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Allow the body to extend behind the AppBar
      appBar: AppBar(
        title: Text(
          'Set Your Price Range',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent, // Make the AppBar transparent
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0, // Remove the shadow
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/14.png', // Replace with your background image path
              fit: BoxFit.cover,
            ),
          ),
          // Content over the background
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 80), // Space to ensure content is below the AppBar
                // Multi-Step Progress Bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.green, // Completed step
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.orange, // Current step
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.grey[300]!, // Incomplete step
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // Display the selected allergies
                Text(
                  'Selected Allergies: ${widget.selectedAllergies.join(', ')}',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
                SizedBox(height: 20),

                // Title for price range selection
                Text(
                  'Select a price range for your recipes:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                SizedBox(height: 10),

                // Predefined Price Range Cards
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _predefinedRanges.map((range) {
                    final isSelected = _selectedCardRange == range;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCardRange = range;
                          _priceRangeLabel = range; // Update price label
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.green[100] : Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? Colors.green : Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          range,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.green[800] : Colors.grey[800],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 20),

                // Slider for price range
                Slider(
                  value: _currentPriceRange,
                  min: 0.0,
                  max: 1.0, // Scale from 0 to 1 for the range
                  divisions: 10, // Number of divisions (for smoother intervals)
                  label: _priceRangeLabel, // Set the label based on current slider value
                  onChanged: (double value) {
                    setState(() {
                      _currentPriceRange = value;
                      _priceRangeLabel = _getPriceRangeLabel(value); // Update the label to reflect the selected range
                      _selectedCardRange = ''; // Deselect predefined cards
                    });
                  },
                ),
                SizedBox(height: 20),

                // Display the selected price range in numbers with $ sign
                Text(
                  'Selected Price Range: $_priceRangeLabel',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),

                SizedBox(height: 30),

                // Submit Button to move to the Restaurant List Screen
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to the Restaurant List Screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RestaurantListScreen(),
                        ),
                      );
                    },
                    child: Text('Search Restaurants'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
