import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Exercise5(),
    );
  }
}
 

class Exercise5 extends StatelessWidget {
  const Exercise5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1222),

      //  AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFF5B5FEF),
        title: const Text("Dashboard"),
        leading: const Icon(Icons.menu),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Greeting
            const Text(
              "Hello, Student! 👋",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Here's your overview",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            //  Cards Row
            Row(
              children: const [
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: DashboardCard(
                      title: "12",
                      subtitle: "COURSES\n3 in progress",
                      icon: Icons.menu_book,
                      color: Color(0xFFB8D4FF),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: DashboardCard(
                      title: "3.8",
                      subtitle: "GPA\nTop 15%",
                      icon: Icons.emoji_events,
                      color: Color(0xFFFFC1D6),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            //  List Section
            const ListItem(
              icon: Icons.access_time,
              title: "Recent Activity",
              subtitle: "2 new updates",
            ),
            const ListItem(
              icon: Icons.assignment,
              title: "Assignments",
              subtitle: "3 pending",
            ),
            const ListItem(
              icon: Icons.settings,
              title: "Settings",
              subtitle: "Profile & prefs",
            ),
          ],
        ),
      ),
    );
  }
}
 

class DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final parts = subtitle.split('\n');
    final label = parts.isNotEmpty ? parts.first : subtitle;
    final detail = parts.length > 1 ? parts.sublist(1).join('\n') : '';

    final hsl = HSLColor.fromColor(color);
    final accentColor = hsl.withLightness(0.35).toColor();
    final iconBackgroundColor = hsl.withLightness(0.88).toColor();

    return Stack(
      fit: StackFit.expand,
      children: [
        // Card
        Container(
          height: double.infinity,
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                  color: accentColor,
                ),
              ),
              if (detail.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.2,
                    color: Colors.black54,
                  ),
                ),
              ],
            ],
          ),
        ),

        // Floating Icon (like UI)
        Positioned(
          top: 8,
          right: 8,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: iconBackgroundColor,
            child: Icon(icon, size: 18, color: accentColor),
          ),
        ),
      ],
    );
  }
}
 

class ListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ListItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            backgroundColor: Colors.white10,
            child: Icon(icon, color: Colors.white),
          ),
          title: Text(title),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        ),
        const Divider(color: Colors.white12),
      ],
    );
  }
}