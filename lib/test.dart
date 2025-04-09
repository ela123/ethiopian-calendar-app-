import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildappbar(),
      body: Container(
        color: Colors.blueAccent,
        child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/newyear-removebg-preview.png'),
                fit: BoxFit.cover,
              ),
            ),))   
);
  }
}





AppBar buildappbar() {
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
