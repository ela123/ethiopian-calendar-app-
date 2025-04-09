import 'package:flutter/material.dart';
import 'package:myapp/appbar.dart';
class Learn extends StatelessWidget {
  const Learn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildappbar(),
    
    );
  }
}

AppBar _buildappbar() {
  return AppBar(
    backgroundColor: const Color.fromARGB(27, 78, 75, 73),
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.menu,
            color: Colors.black,
            size: 30,
          ),
        ),
        const Text(
          'Home',
          style: TextStyle(fontSize: 35, fontFamily: 'Samantha'),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.dark_mode_sharp,
            size: 30,
          ),
        )
      ],
    ),
  );
}
