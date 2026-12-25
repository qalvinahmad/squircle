import 'package:flutter/material.dart';
import 'package:squircle_avatar/squircle_avatar.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5CF6)),
        useMaterial3: true,
      ),
      home: const SquircleHomeScreen(),
    );
  }
}

class SquircleHomeScreen extends StatelessWidget {
  const SquircleHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('squircle_avatar'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: SquircleAvatar(
              size: 40,
              initials: 'A',
              backgroundColor: const Color(0xFF8B5CF6),
              showBadge: true,
              badgeColor: const Color(0xFF4CAF50),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Avatar tapped!')),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Initials, gradients and badges',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SquircleAvatar(
                  size: 56,
                  initials: 'A',
                  backgroundColor: Color(0xFF8B5CF6),
                  showBadge: true,
                  badgeColor: Color(0xFF4CAF50),
                ),
                SquircleAvatar(
                  size: 56,
                  initials: 'JD',
                  backgroundColor: Color(0xFFEC4899),
                  showBadge: true,
                  badgeColor: Color(0xFFF59E0B),
                ),
                SquircleAvatar(
                  size: 56,
                  initials: 'MK',
                  gradient: LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
                  ),
                  showBadge: true,
                  badgeColor: Color(0xFFEF4444),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Sizes, borders and custom badges',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Wrap(
              spacing: 16,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SquircleAvatar(
                  size: 40,
                  initials: 'S',
                  backgroundColor: Color(0xFF0F766E),
                ),
                SquircleAvatar(
                  size: 56,
                  initials: 'TEAM',
                  backgroundColor: Color(0xFF334155),
                  badge: SquircleBadge(
                    size: 22,
                    color: Color(0xFFDC2626),
                    child: Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        height: 1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  badgeOffset: Offset(6, -6),
                ),
                SquircleAvatar(
                  size: 72,
                  borderRadius: BorderRadius.all(Radius.circular(36)),
                  backgroundColor: Colors.white,
                  border: BorderSide(color: Color(0xFF8B5CF6), width: 3),
                  showBadge: true,
                  badgeSize: 18,
                  badgeAlignment: Alignment.bottomRight,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFF8B5CF6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'SquircleContainer with gradient and shadow',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SquircleContainer(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Squircle card',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Children are clipped to the same shape as the background.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
