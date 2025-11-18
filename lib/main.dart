import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(builder: (context) => MyApp(), enabled: !kReleaseMode),
);

enum WidgetPath{
  fatwwoman('assets/Lol.png', 'Ambatakam'),
  ambatakum('assets/history_jokes.png', 'Ah bro bak');
  
  final String assetPath;
  final String text;
  const WidgetPath(this.assetPath, this.text);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seasons',
      home: const SeasonsScreen(),
    );
  }
}

class SeasonsScreen extends StatefulWidget {
  const SeasonsScreen({super.key});

  @override
  State<SeasonsScreen> createState() => _SeasonsScreenState();
}

class _SeasonsScreenState extends State<SeasonsScreen> {
  int franceWidgetIndex = 0;
  int cambodiaWidgetIndex = 0;

  void nextFirstWidget() {
    setState(() {
      franceWidgetIndex = (franceWidgetIndex + 1) % WidgetPath.values.length;
    });
  }

  void nextSecondWidget() {
    setState(() {
      cambodiaWidgetIndex = (cambodiaWidgetIndex + 1) % WidgetPath.values.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final franceWidget = WidgetPath.values[franceWidgetIndex];
    final cambodiaWidget = WidgetPath.values[cambodiaWidgetIndex];
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'SEASONS',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // France Card
                SeasonCard(
                  imagePath: franceWidget.assetPath,
                  text: franceWidget.text,
                  country: 'FRANCE',
                  onTap: nextFirstWidget,
                ),
                const SizedBox(width: 10),
                // Cambodia Card
                SeasonCard(
                  imagePath: cambodiaWidget.assetPath,
                  text: cambodiaWidget.text,
                  country: 'CAMBODIA',
                  onTap: nextSecondWidget,
                ),
              ],
            ),
            const SizedBox(height: 40),
            
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatelessWidget {
  final String imagePath;
  final String text;
  final String country;
  final VoidCallback onTap;
  const SeasonCard({
    super.key,
    required this.imagePath,
    required this.text,
    required this.country,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 250,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            // Image container
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Text and Country
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    country,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

