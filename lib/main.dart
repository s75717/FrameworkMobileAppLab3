import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      home: ImageSwitcher(),
    ));

class ImageSwitcher extends StatefulWidget {
  const ImageSwitcher({super.key});

  @override
  State<ImageSwitcher> createState() => _ImageSwitcherState();
}

class _ImageSwitcherState extends State<ImageSwitcher> {
  String currentImage = 'images/mountain.jpeg';

  void switchToMountain() {
    setState(() {
      currentImage = 'images/mountain.jpeg';
    });
  }

  void switchToBeach() {
    setState(() {
      currentImage = 'images/beach.jpeg';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[500],
      appBar:  AppBar(
        title: const Text('My Application'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image(
              image: AssetImage(currentImage),
              height: 300,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: switchToMountain,
                child: const Text('Show Mountain'),
              ),
              ElevatedButton(
                onPressed: switchToBeach,
                child: const Text('Show Beach'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
