import 'package:flutter/material.dart';
import 'time_screen.dart';

class IngredientsScreen extends StatefulWidget {
  final String skillLevel;

  IngredientsScreen({required this.skillLevel});

  @override
  _IngredientsScreenState createState() => _IngredientsScreenState();
}

class _IngredientsScreenState extends State<IngredientsScreen> {
  final List<String> _ingredients = [];
  final TextEditingController _ingredientController = TextEditingController();

  final Map<String, IconData> ingredientIcons = {
    'Egg': Icons.egg_alt,
    'Pasta': Icons.fastfood,
    'Salt': Icons.local_drink,
    'Olive Oil': Icons.local_drink,
    'Garlic': Icons.add_moderator,
    'Herbs': Icons.grass,
    'Vinegar': Icons.local_dining,
    'Spices': Icons.nature,
  };

  void _addIngredient() {
    final ingredient = _ingredientController.text.trim();
    if (ingredient.isNotEmpty) {
      setState(() {
        _ingredients.add(ingredient);
      });
      _ingredientController.clear();
    }
  }

  void _proceedWithIngredients() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TimeScreen(ingredients: _ingredients),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Ingredients for ${widget.skillLevel} Level',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Welcome, ${widget.skillLevel} Chef!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Recommended Ingredients:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            _buildRecommendedIngredients(),
            SizedBox(height: 30),
            Text(
              'Add Your Own Ingredients:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ingredientController,
                    decoration: InputDecoration(
                      hintText: 'Enter an ingredient',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],
                    ),
                    onSubmitted: (_) => _addIngredient(),
                  ),
                ),
                SizedBox(width: 10),
                IconButton(
                  icon: Icon(Icons.add, color: Colors.black),
                  onPressed: _addIngredient,
                ),
              ],
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _ingredients.map((ingredient) {
                return Chip(
                  label: Text(ingredient),
                  avatar: CircleAvatar(
                    child: Icon(
                      ingredientIcons[ingredient] ?? Icons.kitchen,
                      color: Colors.white,
                    ),
                    backgroundColor: Colors.black,
                  ),
                  deleteIcon: Icon(Icons.close, color: Colors.black),
                  onDeleted: () {
                    setState(() {
                      _ingredients.remove(ingredient);
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: _showReviewPopup,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'Done',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendedIngredients() {
    final ingredients = widget.skillLevel == 'Beginner'
        ? ['Salt and Pepper', 'Olive Oil', 'Garlic']
        : widget.skillLevel == 'Intermediate'
        ? ['Fresh Herbs', 'Vinegar', 'Spices (Cumin, Paprika)']
        : [
      'Exotic Spices (Saffron, Truffle Oil)',
      'High-Quality Olive Oil',
      'Specialty Ingredients (Balsamic Glaze)'
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: ingredients.map((ingredient) {
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.kitchen, color: Colors.black),
                SizedBox(width: 8),
                Text(ingredient, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showReviewPopup() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.8,
          child: StatefulBuilder(
            // Use StatefulBuilder to update the popup content dynamically
            builder: (BuildContext context, StateSetter setModalState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Review Ingredients',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _ingredients.length,
                        itemBuilder: (context, index) {
                          final ingredient = _ingredients[index];
                          return ListTile(
                            leading: Icon(
                              ingredientIcons[ingredient] ?? Icons.kitchen,
                            ),
                            title: Text(ingredient),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                // Update both the popup and main list
                                setState(() {
                                  _ingredients.remove(ingredient);
                                });
                                setModalState(() {});
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('Add'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _proceedWithIngredients();
                          },
                          child: Text('Next'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
