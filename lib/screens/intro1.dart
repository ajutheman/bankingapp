import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final pages = [
    OnboardPage(image: 'assets/intro1.png', title: 'Save Easily', subtitle: 'Deposit plans for your future.'),
    OnboardPage(image: 'assets/intro2.png', title: 'Banking Anywhere', subtitle: 'All services at your fingertips.'),
    OnboardPage(image: 'assets/intro3.png', title: 'Secure & Reliable', subtitle: 'Trust & transparency guaranteed.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Expanded(
          child: PageView.builder(
            controller: _controller,
            itemCount: pages.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) => pages[index],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(pages.length, (index) {
            return Container(
              margin: EdgeInsets.all(4),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: _currentIndex == index ? Colors.purple : Colors.grey,
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: () {
              if (_currentIndex == pages.length - 1) {
                Navigator.pushReplacementNamed(context, '/login');
              } else {
                _controller.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            child: Text(_currentIndex == pages.length - 1 ? 'Get Started' : 'Next'),
          ),
        ),
      ]),
    );
  }
}

class OnboardPage extends StatelessWidget {
  final String image, title, subtitle;
  const OnboardPage({required this.image, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Image.asset(image, height: 300),
      SizedBox(height: 20),
      Text(title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      Text(subtitle, style: TextStyle(fontSize: 16), textAlign: TextAlign.center),
    ]);
  }
}
