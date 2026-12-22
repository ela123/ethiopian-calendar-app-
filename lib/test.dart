import 'package:flutter/material.dart';
import 'package:myapp/appbar.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Home'),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.blueAccent,
          image: DecorationImage(
            image: AssetImage('images/newyear.jpg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
