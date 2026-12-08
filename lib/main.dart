import 'package:flutter/material.dart';
import 'screens/products_screen.dart' as products;
import 'screens/splash_screen.dart' as splash;
import 'screens/staff_login_screen.dart' as login;

void main() {
  runApp(const SmartInventoryApp());
}

const navy = Color(0xFF142B4A);
const background = Color(0xFFF5F7FA);
const lightBlue = Color(0xFFEAF0F7);

class SmartInventoryApp extends StatelessWidget {
  const SmartInventoryApp({super.key});

 @override
Widget build(BuildContext context) {
  return MaterialApp(
    title: 'Smart Inventory',
    debugShowCheckedModeBanner: false,

    // Keep your existing theme: setting here.

    home: const splash.SplashScreen(),

    routes: {
      '/login': (context) => const login.StaffLoginScreen(),
      '/dashboard': (context) => const DashboardScreen(),
      '/provisions': (context) => const products.ProductsScreen(),
    },
  );
}
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  backgroundColor: navy,
  foregroundColor: Colors.white,
  title: const Text(
    'Smart Inventory',
    style: TextStyle(fontWeight: FontWeight.bold),
  ),
  actions: [
    IconButton(
      tooltip: 'View Provisions',
      icon: const Icon(Icons.inventory_2_outlined),
      onPressed: () {
        Navigator.pushNamed(context, '/provisions');
      },
    ),
    IconButton(
      onPressed: () {},
      icon: const Icon(Icons.notifications_outlined),
    ),
    const Padding(
      padding: EdgeInsets.only(right: 16),
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, color: navy),
      ),
    ),
  ],
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Welcome back! Here is your inventory overview.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 22),

            // Inventory summary cards
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth > 600 ? 4 : 2;

                return GridView.count(
                  crossAxisCount: columns,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.35,
                  children: const [
                    SummaryCard(
                      title: 'Total Products',
                      value: '248',
                      icon: Icons.inventory_2_outlined,
                      color: navy,
                    ),
                    SummaryCard(
                      title: 'Stock Value',
                      value: 'GH₵ 24,500',
                      icon: Icons.account_balance_wallet_outlined,
                      color: Colors.green,
                    ),
                    SummaryCard(
                      title: 'Low Stock',
                      value: '12',
                      icon: Icons.warning_amber_rounded,
                      color: Colors.orange,
                    ),
                    SummaryCard(
                      title: 'Suppliers',
                      value: '18',
                      icon: Icons.people_outline,
                      color: Colors.blue,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 25),

            // Inventory chart
            const SectionTitle(title: 'Inventory Overview'),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Stock movement',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: CustomPaint(
                      painter: InventoryChartPainter(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.circle, color: navy, size: 10),
                      SizedBox(width: 6),
                      Text('Stock received'),
                      SizedBox(width: 20),
                      Icon(Icons.circle, color: Colors.orange, size: 10),
                      SizedBox(width: 6),
                      Text('Stock issued'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Low stock alerts
            const SectionTitle(title: 'Low Stock Alerts'),

            const SizedBox(height: 12),

            const StockAlert(
              product: 'Printer Paper',
              quantity: '5 units remaining',
            ),
            const StockAlert(
              product: 'Blue Pens',
              quantity: '8 units remaining',
            ),
            const StockAlert(
              product: 'A4 Envelopes',
              quantity: '3 units remaining',
            ),

            const SizedBox(height: 25),

            // Recent activities
            const SectionTitle(title: 'Recent Activities'),

            const SizedBox(height: 12),

            const ActivityItem(
              title: 'Stock received',
              description: 'Laptop accessories added',
              time: 'Today, 10:30 AM',
              icon: Icons.add_box_outlined,
              color: Colors.green,
            ),
            const ActivityItem(
              title: 'Stock issued',
              description: 'Printer paper removed',
              time: 'Today, 9:15 AM',
              icon: Icons.outbox_outlined,
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}

// Summary card widget
class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 25),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// Section heading widget
class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: navy,
      ),
    );
  }
}

// Low stock alert widget
class StockAlert extends StatelessWidget {
  final String product;
  final String quantity;

  const StockAlert({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                Text(
                  quantity,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const Text(
            'Low',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// Recent activity widget
class ActivityItem extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final IconData icon;
  final Color color;

  const ActivityItem({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// Simple inventory chart
class InventoryChartPainter extends CustomPainter {
  const InventoryChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = i * size.height / 3;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    void drawLine(List<Offset> points, Color color) {
      final path = Path();
      final paint = Paint()
        ..color = color
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final adjusted = points
          .map((p) => Offset(p.dx * size.width, p.dy * size.height))
          .toList();

      path.moveTo(adjusted.first.dx, adjusted.first.dy);

      for (int i = 1; i < adjusted.length; i++) {
        path.lineTo(adjusted[i].dx, adjusted[i].dy);
      }

      canvas.drawPath(path, paint);
    }

    drawLine(
      [
        const Offset(0, 0.65),
        const Offset(0.2, 0.4),
        const Offset(0.4, 0.52),
        const Offset(0.6, 0.25),
        const Offset(0.8, 0.35),
        const Offset(1, 0.12),
      ],
      navy,
    );

    drawLine(
      [
        const Offset(0, 0.8),
        const Offset(0.2, 0.7),
        const Offset(0.4, 0.75),
        const Offset(0.6, 0.6),
        const Offset(0.8, 0.72),
        const Offset(1, 0.55),
      ],
      Colors.orange,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
