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
              child: Text(
                "Skip",
                style: TextStyle(color: Color(0xfff17143), fontSize: 18),
              ),
            ),
            Spacer(),

            CustomRow(
              title: "All Inclusive",
              icon: Icons.flash_on,
              color: Color(0xfff17143),
            ),
            CustomRow(title: "Financial"),
            CustomRow(
              title: "Platform",
              icon: Icons.rectangle,
              color: Color(0xfff17143),
            ),

            SizedBox(height: size.height * .05),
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

class CustomRow extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Color? color;
  const CustomRow({super.key, this.icon, required this.title, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 10),

        if (icon != null)
          CircleAvatar(
            radius: 16,
            backgroundColor:
                color == null
                    ? Color(0xfff17143)
                    : color!.withValues(alpha: 0.2),
            child: Icon(icon, color: color, size: 18),
          ),
      ],
    );
  }
}
