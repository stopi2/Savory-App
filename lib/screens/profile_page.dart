import 'package:flutter/material.dart';
import 'user_profile.dart';

class ProfilePage extends StatefulWidget {
  final UserProfile userProfile;

  ProfilePage({required this.userProfile});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _dobController;
  late TextEditingController _allergyController;
  late TextEditingController _foodTypeController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current profile data
    _firstNameController = TextEditingController(text: widget.userProfile.firstName);
    _lastNameController = TextEditingController(text: widget.userProfile.lastName);
    _dobController = TextEditingController(text: widget.userProfile.dob);
    _allergyController = TextEditingController(text: widget.userProfile.allergy);
    _foodTypeController = TextEditingController(text: widget.userProfile.foodType);
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        // Update the profile information
        widget.userProfile.firstName = _firstNameController.text;
        widget.userProfile.lastName = _lastNameController.text;
        widget.userProfile.dob = _dobController.text;
        widget.userProfile.allergy = _allergyController.text;
        widget.userProfile.foodType = _foodTypeController.text;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile updated successfully!')),
      );
      Navigator.pop(context); // Return to the previous screen
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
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
              TextFormField(
                controller: _allergyController,
                decoration: InputDecoration(labelText: 'Food Allergy'),
              ),
              TextFormField(
                controller: _foodTypeController,
                decoration: InputDecoration(labelText: 'Preferred Food Type'),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _saveProfile,
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
