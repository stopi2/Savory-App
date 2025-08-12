import 'package:flutter/material.dart';
import 'ingredients_screen.dart';

// Define custom colors for skill levels
const Color lightGreen = Color(0xFFA63C31); // Light Green for Beginner
const Color blue = Color(0xFFC3685D); // Blue for Intermediate
const Color yellowGreen = Color(0xFFC3C36B); // Yellow-Green for Professional

class SkillLevelScreen extends StatefulWidget {
  @override
  _SkillLevelScreenState createState() => _SkillLevelScreenState();
}

class _SkillLevelScreenState extends State<SkillLevelScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation1;
  late Animation<Offset> _slideAnimation2;
  late Animation<Offset> _slideAnimation3;
  late Animation<int> _textAnimation; // Animation for typewriter effect

  @override
  void initState() {
    super.initState();

    // Set up animation controller
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    // Slide animations for each button
    _slideAnimation1 = Tween<Offset>(
      begin: Offset(1.0, 0.0), // Start from the right
      end: Offset.zero, // End at the original position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _slideAnimation2 = Tween<Offset>(
      begin: Offset(1.0, 0.0), // Start from the right
      end: Offset.zero, // End at the original position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _slideAnimation3 = Tween<Offset>(
      begin: Offset(1.0, 0.0), // Start from the right
      end: Offset.zero, // End at the original position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Typewriter animation for the "Select Skill Level" text
    _textAnimation = IntTween(begin: 0, end: 'Select Skill Level'.length).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Start animations
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set the background to pure white
      body: Stack(
        children: [
          // AppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBar(
              backgroundColor: Colors.transparent, // Transparent background
              elevation: 0, // No shadow
              iconTheme: IconThemeData(color: Colors.black), // Icon color
            ),
          ),

          // Main content of the screen
          Positioned.fill(
            top: 80, // Add top margin to avoid overlap with AppBar
            child: Column(
              children: [
                // Chef Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(15), // Optional: Add rounded corners
                  child: Image.asset(
                    'assets/19.jpg', // Path to the chef image
                    height: 330, // Adjusted height for the image
                    fit: BoxFit.cover, // Adjust the image's fit
                  ),
                ),
                SizedBox(height: 20),

                // Select Skill Level Text
                AnimatedBuilder(
                  animation: _textAnimation,
                  builder: (context, child) {
                    String textToShow = 'Select Skill Level'.substring(0, _textAnimation.value);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Text(
                        textToShow,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    );
                  },
                ),
                SizedBox(height: 10), // Reduce space above buttons

                // Buttons
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start, // Align buttons closer to the top
                    children: [
                      SlideTransition(
                        position: _slideAnimation1,
                        child: Card(
                          elevation: 10.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Container(
                            width: 300,
                            height: 60,
                            decoration: BoxDecoration(
                              color: lightGreen, // Light Green for Beginner
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => IngredientsScreen(skillLevel: 'Beginner')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent, // Transparent background
                                padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 40.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                textStyle: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white, // Text color inside button
                                ),
                              ),
                              child: Text(
                                'Beginner',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      SlideTransition(
                        position: _slideAnimation2,
                        child: Card(
                          elevation: 10.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Container(
                            width: 300,
                            height: 60,
                            decoration: BoxDecoration(
                              color: blue, // Blue for Intermediate
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => IngredientsScreen(skillLevel: 'Intermediate')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent, // Transparent background
                                padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 40.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                textStyle: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white, // Text color inside button
                                ),
                              ),
                              child: Text(
                                'Intermediate',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      SlideTransition(
                        position: _slideAnimation3,
                        child: Card(
                          elevation: 10.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Container(
                            width: 300,
                            height: 60,
                            decoration: BoxDecoration(
                              color: yellowGreen, // Yellow-Green for Professional
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => IngredientsScreen(skillLevel: 'Professional')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent, // Transparent background
                                padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 40.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                textStyle: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white, // Text color inside button
                                ),
                              ),
                              child: Text(
                                'Professional',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
