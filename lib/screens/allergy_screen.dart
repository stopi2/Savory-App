import 'package:flutter/material.dart';
import 'package:savory/screens/price_range_screen.dart';

class AllergyScreen extends StatefulWidget {
  final String foodDescription;

  AllergyScreen({required this.foodDescription});

  @override
  _AllergyScreenState createState() => _AllergyScreenState();
}

class _AllergyScreenState extends State<AllergyScreen> {
  List<String> _selectedAllergies = [];
  final List<Map<String, dynamic>> _allergens = [
    {'name': 'Peanuts', 'icon': Icons.emoji_food_beverage},
    {'name': 'Tree nuts', 'icon': Icons.park},
    {'name': 'Eggs', 'icon': Icons.egg},
    {'name': 'Milk', 'icon': Icons.local_drink},
    {'name': 'Wheat', 'icon': Icons.grass},
    {'name': 'Soy', 'icon': Icons.rice_bowl},
    {'name': 'Fish', 'icon': Icons.set_meal},
    {'name': 'Shellfish', 'icon': Icons.beach_access},
  ];

  TextEditingController _otherAllergyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          '',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/18.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: kToolbarHeight + 50),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'You described your food preference as:',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        '"${widget.foodDescription}"',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Please select any allergies you have:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: GridView.builder(
                    itemCount: _allergens.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      final allergy = _allergens[index]['name'];
                      final icon = _allergens[index]['icon'];
                      final isSelected = _selectedAllergies.contains(allergy);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedAllergies.remove(allergy);
                            } else {
                              _selectedAllergies.add(allergy);
                            }
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.green[100] : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? Colors.green : Colors.grey[400]!,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                icon,
                                color: isSelected ? Colors.green : Colors.grey[700],
                                size: 36,
                              ),
                              SizedBox(height: 8),
                              Text(
                                allergy,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.green[800]
                                      : Colors.grey[800],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _otherAllergyController,
                        decoration: InputDecoration(
                          hintText: 'Other Allergies',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        final otherAllergy = _otherAllergyController.text.trim();
                        if (otherAllergy.isNotEmpty &&
                            !_selectedAllergies.contains(otherAllergy)) {
                          setState(() {
                            _selectedAllergies.add(otherAllergy);
                          });
                        }
                        _otherAllergyController.clear();
                      },
                      icon: Icon(Icons.add, color: Colors.green),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PriceRangeScreen(selectedAllergies: _selectedAllergies),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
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
