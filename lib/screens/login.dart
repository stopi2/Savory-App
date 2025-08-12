import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'create_profile.dart';
import 'register.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  late AnimationController _controller;
  late Animation<int> _textAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize the AnimationController and Animation
    _controller = AnimationController(
      duration: Duration(seconds: 3), // Animation duration
      vsync: this,
    );

    // Creating a text animation that shows 1 character at a time
    _textAnimation = IntTween(begin: 0, end: 'Welcome Back'.length).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Start the animation when the page is loaded
    _controller.forward();
  }

  Future<void> _login() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    // Retrieve stored credentials
    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString('registered_email');
    final storedPassword = prefs.getString('registered_password');

    if (storedEmail == email && storedPassword == password) {
      // Credentials match, navigate to CreateProfilePage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => CreateProfilePage(),
        ),
      );
    } else {
      // Credentials do not match, show error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid credentials. Please register first or try again.',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _navigateToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterPage(
          onRegister: (email, password) {
            Navigator.pop(context); // Return to login page after registration
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Dispose the controller when no longer needed
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/14.png'), // Background image
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Welcome Text with typewriter animation
                AnimatedBuilder(
                  animation: _textAnimation,
                  builder: (context, child) {
                    // Generate text based on the animation value
                    String textToShow = 'Welcome Back'.substring(0, _textAnimation.value);

                    // Return the animated text widget
                    return Align(
                      alignment: Alignment.topCenter, // Keep the text on the left
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40.0), // Adjust the top padding
                        child: Text(
                          textToShow,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.0),

                // Login Form Container
                Container(
                  padding: EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8), // Background with opacity
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Please sign in',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 16.0),

                      // Email TextField
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle: TextStyle(color: Colors.black54),
                          border: UnderlineInputBorder(),
                        ),
                      ),

                      SizedBox(height: 16.0),

                      // Password TextField
                      TextField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          labelStyle: TextStyle(color: Colors.black54),
                          border: UnderlineInputBorder(),
                          suffixIcon: Icon(Icons.visibility_off, color: Colors.grey),
                        ),
                        obscureText: true,
                      ),

                      SizedBox(height: 16.0),

                      // Forgot Password and Sign Up Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              // Forgot Password action
                            },
                            child: Text(
                              'Forgot password?',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          TextButton(
                            onPressed: _navigateToRegister,
                            child: Text(
                              'Register',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Circular Arrow Button
                SizedBox(height: 20.0),
                FloatingActionButton(
                  onPressed: _login,
                  backgroundColor: Colors.black,
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
