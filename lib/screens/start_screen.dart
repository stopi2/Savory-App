import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class StartScreen extends StatefulWidget {
  @override
  _StartScreenState createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the video player controller with the video file
    _controller = VideoPlayerController.asset('assets/background_video.mp4')
      ..initialize().then((_) {
        // Ensure the first frame is shown
        setState(() {});
        _controller.play(); // Start playing the video
        _controller.setLooping(true); // Loop the video
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose(); // Dispose of the controller when the widget is disposed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Video (fit to cover entire screen)
          Positioned.fill(
            child: _controller.value.isInitialized
                ? FittedBox(
              fit: BoxFit.cover, // Ensure the video covers the screen without distortion
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            )
                : Center(child: CircularProgressIndicator()), // Show loading spinner while video is loading
          ),

          // Semi-transparent overlay to darken the video and make text visible
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.4), // Dark overlay to improve text visibility
            ),
          ),

          // Centered Title Text ("Pixi")
          Center(
            child: Text(
              'Savory',
              style: TextStyle(
                fontSize: 60, // Adjusted to make it large and prominent
                fontWeight: FontWeight.bold,
                color: Colors.white, // White text for contrast against dark background
                shadows: [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.7), // Shadow to enhance text visibility
                  ),
                ],
              ),
            ),
          ),

          // White section at the bottom with rounded edges
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 150, // Height of the white section at the bottom
              decoration: BoxDecoration(
                color: Colors.white, // White background for this section
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), // Rounded top-left corner
                  topRight: Radius.circular(30), // Rounded top-right corner
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Align(
                  alignment: Alignment.center,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16), // Rounded corners for the button
                      ),
                      backgroundColor: Colors.black, // Button color
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15), // Padding for button
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, 'screens/login'); // Navigate to login screen
                    },
                    child: Icon(
                      Icons.arrow_forward,
                      color: Colors.white, // White icon for visibility
                      size: 30, // Adjust size of the arrow icon
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
