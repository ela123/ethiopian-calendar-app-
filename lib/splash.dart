import 'dart:async';

import 'package:flutter/material.dart';
import 'package:myapp/home.dart';

class Splash extends StatefulWidget {
  final VoidCallback? onThemeToggle;

  const Splash({super.key, this.onThemeToggle});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Home(onThemeToggle: widget.onThemeToggle),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(127, 87, 66, 4),
        constraints: const BoxConstraints.expand(),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'images/file.png',
                    fit: BoxFit.contain,
                    height: size.height * 9 / 16,
                    width: size.width * 2 / 3,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Familiarize yourself with the Ethiopian calendar',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20.0, color: Colors.black),
                ),
                const SizedBox(height: 8),
                const Text(
                  'እራስዎን ከኢትዮጵያ ዘመን አቆጣጠር ያስተዋውቁ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.0,
                    fontFamily: 'amharic',
                    color: Colors.amberAccent,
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
