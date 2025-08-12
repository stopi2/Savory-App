import 'package:flutter/material.dart';
import 'dart:math'; // For the clock animation
import 'recipe_recommendation_screen.dart';

class TimeScreen extends StatefulWidget {
  final List<String> ingredients;

  TimeScreen({required this.ingredients});

  @override
  _TimeScreenState createState() => _TimeScreenState();
}

class _TimeScreenState extends State<TimeScreen> {
  final TextEditingController _timeController = TextEditingController();
  double _selectedTime = 0; // Selected time in minutes

  void _updateTimeFromController() {
    final time = int.tryParse(_timeController.text);
    if (time != null) {
      setState(() {
        _selectedTime = time.toDouble();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Set Cooking Time',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white, // Set background to pure white
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              // Interactive Clock Section
              InteractiveClock(
                selectedTime: _selectedTime,
                onTimeChanged: (value) {
                  setState(() {
                    _selectedTime = value;
                    _timeController.text = _selectedTime.toStringAsFixed(0);
                  });
                },
              ),
              SizedBox(height: 40), // Adjusted spacing for text
              // Time input section
              Text(
                'How much time do you have for cooking?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _timeController,
                      keyboardType: TextInputType.number,
                      onSubmitted: (_) => _updateTimeFromController(),
                      decoration: InputDecoration(
                        hintText: 'Enter time in minutes',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        _selectedTime += 5; // Increment time by 5 minutes
                        _timeController.text = _selectedTime.toStringAsFixed(0);
                      });
                    },
                    child: Icon(Icons.add, color: Colors.white), // White "+" icon
                    backgroundColor: Colors.black, // Black button background
                  ),
                ],
              ),
              SizedBox(height: 30),
              // Navigation buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black, // Black button background
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Back',
                      style: TextStyle(color: Colors.white), // White text
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_selectedTime <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please set a valid cooking time.'),
                          ),
                        );
                        return;
                      }

                      // Navigate to RecipeRecommendationScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeRecommendationScreen(
                            ingredients: widget.ingredients,
                            time: _selectedTime.toInt(),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black, // Black button background
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Next',
                      style: TextStyle(color: Colors.white), // White text
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InteractiveClock extends StatefulWidget {
  final double selectedTime; // Current selected time in minutes
  final Function(double) onTimeChanged; // Callback to update the time

  InteractiveClock({required this.selectedTime, required this.onTimeChanged});

  @override
  _InteractiveClockState createState() => _InteractiveClockState();
}

class _InteractiveClockState extends State<InteractiveClock> {
  double _rotationAngle = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          final angle = atan2(
              details.localPosition.dy - 125, details.localPosition.dx - 125);
          _rotationAngle = angle;
          final normalizedTime = ((_rotationAngle / (2 * pi)) * 60).abs() % 60;
          widget.onTimeChanged(normalizedTime);
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Circular Clock Background with Beige Color
          Container(
            width: 250, // Clock size
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFF5F5DC), // Beige color
              border: Border.all(
                color: Colors.brown, // Optional: a light brown border
                width: 5,
              ),
            ),
          ),
          // Food Icons as Hour Markers
          Positioned(top: 30, child: Text('🥚', style: TextStyle(fontSize: 18))),
          Positioned(bottom: 30, child: Text('🍳', style: TextStyle(fontSize: 18))),
          Positioned(left: 30, child: Text('🥬', style: TextStyle(fontSize: 18))),
          Positioned(right: 30, child: Text('🍅', style: TextStyle(fontSize: 18))),
          // Rotating Clock Hand
          Transform.rotate(
            angle: -_rotationAngle, // Rotate clockwise
            child: Container(
              width: 120, // Adjusted hand size for larger clock
              height: 2,
              color: Colors.black, // Black clock hand
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Center Pulse Animation
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
