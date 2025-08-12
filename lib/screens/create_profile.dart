import 'package:flutter/material.dart';
import 'main_menu_screen.dart';
import 'user_profile.dart';

class CreateProfilePage extends StatefulWidget {
  @override
  _CreateProfilePageState createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dobController = TextEditingController();
  final _allergyController = TextEditingController();
  final _foodTypeController = TextEditingController();

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      UserProfile userProfile = UserProfile(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        dob: _dobController.text,
        allergy: _allergyController.text,
        foodType: _foodTypeController.text,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainMenuScreen(userProfile: userProfile),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/15.png'), // Background image (optional)
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Form Title
                Padding(
                  padding: const EdgeInsets.only(bottom: 5.0, top: 300.0), // Add top padding
                  child: Text(
                    'Create Your Profile',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                // Transparent Form Container
                Container(
                  padding: EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8), // Semi-transparent white background
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: <Widget>[
                        // First Name Field
                        TextFormField(
                          controller: _firstNameController,
                          decoration: InputDecoration(labelText: 'First Name'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your first name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.0),

                        // Last Name Field
                        TextFormField(
                          controller: _lastNameController,
                          decoration: InputDecoration(labelText: 'Last Name'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your last name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.0),

                        // Date of Birth Field
                        TextFormField(
                          controller: _dobController,
                          decoration: InputDecoration(labelText: 'Date of Birth'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your date of birth';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.0),

                        // Allergy Field
                        TextFormField(
                          controller: _allergyController,
                          decoration: InputDecoration(labelText: 'Food Allergy'),
                        ),
                        SizedBox(height: 16.0),

                        // Preferred Food Type Field
                        TextFormField(
                          controller: _foodTypeController,
                          decoration: InputDecoration(labelText: 'Preferred Food Type'),
                        ),
                        SizedBox(height: 20.0),

                        // Save Profile Button
                        ElevatedButton(
                          onPressed: _saveProfile,
                          child: Text(
                            'Save Profile',
                            style: TextStyle(color: Colors.white), // Explicitly set text color to white
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black, // Set button background color to black
                            padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                        ),
                      ],
                    ),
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
