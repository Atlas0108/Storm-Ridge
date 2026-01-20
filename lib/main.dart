import 'package:flutter/material.dart';
import 'screens/lights_screen.dart';
import 'screens/power_screen.dart';
import 'screens/water_screen.dart';
import 'screens/gate_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/index_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Storm Ridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          brightness: Brightness.dark,
          primary: Color(0xFF1A1A1A),
          surface: Color(0xFF0F0F0F),
          background: Color(0xFF000000),
          onSurface: Color(0xFFE0E0E0),
          onBackground: Color(0xFFE0E0E0),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF000000),
      ),
      home: const GridMenuScreen(),
    );
  }
}

class GridMenuScreen extends StatelessWidget {
  const GridMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      MenuItem(title: 'Lights', icon: Icons.lightbulb_outline),
      MenuItem(title: 'Power', icon: Icons.bolt),
      MenuItem(title: 'Water', icon: Icons.water_drop_outlined),
      MenuItem(title: 'Gate', icon: Icons.fence),
      MenuItem(title: 'Weather', icon: Icons.cloud),
      MenuItem(title: 'Index', icon: Icons.table_chart),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'STORM RIDGE SYSTEM CONTROL',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF666666),
                      letterSpacing: 2.0,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF4CAF50),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'ONLINE',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4CAF50),
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    return _MenuItemCard(item: menuItems[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuItem {
  final String title;
  final IconData icon;

  MenuItem({required this.title, required this.icon});
}

class _MenuItemCard extends StatelessWidget {
  final MenuItem item;

  const _MenuItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    Widget destination;
    switch (item.title) {
      case 'Lights':
        destination = const LightsScreen();
        break;
      case 'Power':
        destination = const PowerScreen();
        break;
      case 'Water':
        destination = const WaterScreen();
        break;
      case 'Gate':
        destination = const GateScreen();
        break;
      case 'Weather':
        destination = const WeatherScreen();
        break;
      case 'Index':
        destination = const IndexScreen();
        break;
      default:
        destination = const LightsScreen();
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          border: Border.all(
            color: const Color(0xFF333333),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    size: 48,
                    color: const Color(0xFFE0E0E0),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item.title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFE0E0E0),
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            if (item.title == 'Power')
              Positioned(
                top: 8,
                left: 8,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFA000),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '1 WARNING',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFFA000),
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (item.title == 'Gate')
              Positioned(
                top: 8,
                left: 8,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE0E0E0),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'CLOSED',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFE0E0E0),
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
