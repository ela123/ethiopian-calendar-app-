import 'package:flutter/material.dart';
import 'package:myapp/appbar.dart';

class Learn extends StatelessWidget {
  final VoidCallback? onThemeToggle;

  const Learn({super.key, this.onThemeToggle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Bahire Hasab',
        onThemeToggle: onThemeToggle,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ባህረ ሃሳብ (Bahire Hasab)',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Bahire Hasab (Sea of Thoughts) is the traditional Ethiopian '
                    'computational system used to determine movable feasts, fasts, '
                    'and calendar cycles.',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ዋና ዋና ፅንሰ ሃሳቦች (Key Concepts)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('• ዓመተ ዓለም (Amete Alem): Years since creation (Year + 5500)'),
                  SizedBox(height: 4),
                  Text('• ወንጌላዊ (Evangelist): Matthew, Mark, Luke, John cycle'),
                  SizedBox(height: 4),
                  Text('• መባጃ ሐመር (Mebaja Hamer): Base day for movable feasts'),
                  SizedBox(height: 4),
                  Text('• አበቅቴ እና መጥቅዕ (Abekte & Metqi): Lunar-solar cycle values'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
