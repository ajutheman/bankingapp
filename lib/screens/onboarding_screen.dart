import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_OnboardData> _pages = [
    _OnboardData('assets/intro1.png', 'Save Smartly', 'Tailored deposit plans for your future.'),
    _OnboardData('assets/intro2.png', 'Anywhere Access', 'Bank anywhere, anytime at your ease.'),
    _OnboardData('assets/intro3.png', 'Trusted & Secure', 'Banking with end-to-end encryption.'),
  ];

  void _nextPage() {
    if (_currentIndex == _pages.length - 1) {
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Expanded(
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(page.imagePath, height: 300),
                    const SizedBox(height: 30),
                    Text(page.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(page.subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
                  ],
                ),
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_pages.length, (index) {
            return Container(
              margin: const EdgeInsets.all(4),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentIndex == index ? Colors.purple : Colors.grey.shade300,
              ),
            );
          }),
        ),
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(_currentIndex == _pages.length - 1 ? 'Get Started' : 'Next'),
          ),
        ),
      ]),
    );
  }
}

class _OnboardData {
  final String imagePath;
  final String title;
  final String subtitle;

  const _OnboardData(this.imagePath, this.title, this.subtitle);
}
