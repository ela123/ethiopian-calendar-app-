import 'package:flutter/material.dart';
import 'package:myapp/appbar.dart';
import 'package:myapp/learn.dart';
import 'package:myapp/nav.dart';

class Home extends StatefulWidget {
  final VoidCallback? onThemeToggle;

  const Home({super.key, this.onThemeToggle});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  void _showComingSoon(String featureName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$featureName — በቅርቡ ይመጣል (Coming soon)')),
    );
  }

  Widget _buildFeatureCard({
    required String imagePath,
    required String buttonLabel,
    required VoidCallback onPressed,
    required double height,
    required double width,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
            height: height * 0.15,
            width: width * 0.65,
            fit: BoxFit.fitHeight,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: onPressed,
            child: Text(
              buttonLabel,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontFamily: 'amharic',
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Home',
        showMenuButton: true,
        onThemeToggle: widget.onThemeToggle,
      ),
      body: Stack(
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('images/newyear.jpg'),
              ),
            ),
          ),
          Container(
            height: size.height,
            width: size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: FractionalOffset.topCenter,
                end: FractionalOffset.bottomCenter,
                colors: [
                  const Color.fromARGB(255, 41, 28, 28).withOpacity(0.6),
                  Colors.black.withOpacity(1.0),
                ],
                stops: const [0.0, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildFeatureCard(
                      imagePath: 'images/calc.png',
                      buttonLabel: 'በዓላትን ለማስላት',
                      height: size.height,
                      width: size.width,
                      onPressed: () => _showComingSoon('በዓላትን ለማስላት'),
                    ),
                    _buildFeatureCard(
                      imagePath: 'images/calc2.png',
                      buttonLabel: 'ባህረ ሃሳብ ለመማር',
                      height: size.height,
                      width: size.width,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Learn(
                              onThemeToggle: widget.onThemeToggle,
                            ),
                          ),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      imagePath: 'images/calc3.png',
                      buttonLabel: 'የልደት ቀኖትን ለማስላት',
                      height: size.height,
                      width: size.width,
                      onPressed: () => _showComingSoon('የልደት ቀኖትን ለማስላት'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Navbar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          if (index == 1) {
            _showComingSoon('Search');
          } else if (index == 2) {
            _showComingSoon('Profile');
          }
        },
      ),
    );
  }
}
