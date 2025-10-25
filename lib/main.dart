import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(16),
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/gtb_bg.png"),
            fit: BoxFit.fitHeight,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: size.height * .1),
            Align(
              alignment: Alignment.centerRight,
              child: Text("Skip", style: TextStyle(color: Colors.amber)),
            ),
            Spacer(),
            Row(
              children: [
                Text(
                  "All Inclusive",
                  style: TextStyle(color: Colors.white, fontSize: 38),
                ),
                Icon(Icons.star, color: Colors.amber),
              ],
            ),
            Row(
              children: [
                Text(
                  "Financial",
                  style: TextStyle(color: Colors.white, fontSize: 38),
                ),
                Icon(Icons.wallet, color: Colors.amber),
              ],
            ),
            Row(
              children: [
                Text(
                  "Platform",
                  style: TextStyle(color: Colors.white, fontSize: 38),
                ),
                Icon(Icons.rectangle, color: Colors.amber),
              ],
            ),
            Row(
              children: [
                Icon(Icons.circle, size: 30, color: Colors.white),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      width: 1,
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    "Next",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ],
            ),

            SizedBox(height: size.height * .1),
          ],
        ),
      ),
    );
  }
}
