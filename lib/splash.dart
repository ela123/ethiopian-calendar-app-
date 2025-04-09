
import 'package:flutter/material.dart';
import 'package:myapp/home.dart';
class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  @override
  void initState() {
    super.initState();
    _navigator();
  }

  _navigator() async {
    await Future.delayed(const Duration(seconds: 2), () {});
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const Home()));
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Container(
          color: const Color.fromARGB(127, 87, 66, 4),
          constraints: const BoxConstraints.expand(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  'images/file.png',
                  fit: BoxFit.contain,
                  height: height * 9 / 16,
                  width: width * 2 / 3,
                ),
              ),
              const Text(
                " Familiarize yourself with" " the Ethiopian calendar ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20.0, color: Colors.black),
              ),
              const Text(
                "  እራስዎን ከኢትዮጵያ ዘመን አቆጣጠር " "  ያስተዋወቁ ",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20.0,
                    fontFamily: 'amharic',
                    color: Colors.amberAccent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
