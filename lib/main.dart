import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController(initialPage: 0);
  String buttonText = "Next";
  void _skip() {
    print("Skip button");
  }

  void _next() {
    final isLast = (_controller.page ?? 0) == items.length - 1;

    if (isLast) {
      setState(() {
        buttonText = "Login";
      });
      _skip();
    } else {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  List<OnboardingModel> items = [
    OnboardingModel(
      title: "All Inclusive",
      title2: "Financal",
      title3: "Platform",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "Secure ",
      title2: "Mobile",
      title3: "Banking",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "Instant ",
      title2: "Money",
      title3: "Transfer",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "All Inclusive",
      title2: "Financal",
      title3: "Platform",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "All Inclusive",
      title2: "Financal",
      title3: "Platform",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "All Inclusive",
      title2: "Financal",
      title3: "Platform",
      icon: Icons.flash_on,
    ),
    OnboardingModel(
      title: "All Inclusive",
      title2: "Financal",
      title3: "Platform",
      icon: Icons.flash_on,
    ),
  ];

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
            SizedBox(
              height: size.height * .2,
              child: PageView.builder(
                controller: _controller,
                itemCount: items.length,
                itemBuilder:
                    (context, index) =>
                        OnboardingCard(size: size, item: items[index]),
              ),
            ),
            SizedBox(height: size.height * .05),
            Row(
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: items.length,
                  effect: WormEffect(),
                  onDotClicked: (index) {
                    _controller.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  },
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    _next();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        width: 1,
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      buttonText,
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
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

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({super.key, required this.size, required this.item});
  final OnboardingModel item;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomRow(
            title: item.title,
            icon: Icons.flash_on,
            color: Color(0xfff17143),
          ),
          CustomRow(title: "Financial"),
          CustomRow(
            title: "Platform",
            icon: Icons.rectangle,
            color: Color(0xfff17143),
          ),
        ],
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

class OnboardingModel {
  final String title;
  final String title2;
  final String title3;
  final IconData? icon;

  const OnboardingModel({
    required this.title,
    this.icon,
    required this.title2,
    required this.title3,
  });
}
