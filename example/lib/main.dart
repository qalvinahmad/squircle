import 'package:material_ui/material_ui.dart';

import 'gallery.dart';
import 'squircle_playground.dart';

void main() {
  runApp(const SquircleExampleApp());
}

class SquircleExampleApp extends StatelessWidget {
  const SquircleExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'squircle_avatar example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Geist',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5CF6)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Switches between the playground and a page of ready-made examples.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          _page == 0 ? const SquirclePlayground() : const SquircleHomeScreen(),
      bottomNavigationBar: Theme(
        data: ThemeData(brightness: Brightness.dark, fontFamily: 'Geist'),
        child: NavigationBar(
          backgroundColor: const Color(0xFF121212),
          height: 60,
          selectedIndex: _page,
          onDestinationSelected: (page) => setState(() => _page = page),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.tune), label: 'Playground'),
            NavigationDestination(
              icon: Icon(Icons.grid_view),
              label: 'Examples',
            ),
          ],
        ),
      ),
    );
  }
}
