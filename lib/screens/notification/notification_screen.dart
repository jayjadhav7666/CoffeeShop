import 'package:coffee_shop/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'Promotion',
        'subtitle': 'Get 50% discount for your next order!',
        'time': '2 min ago',
        'icon': Iconsax.percentage_circle,
        'color': Colors.orange,
        'isNew': true,
      },
      {
        'title': 'Order Status',
        'subtitle': 'Your coffee is being prepared.',
        'time': '10 min ago',
        'icon': Iconsax.coffee,
        'color': xprimaryColor,
        'isNew': true,
      },
      {
        'title': 'New Arrivals',
        'subtitle': 'Try our new Irish Coffee today!',
        'time': '1 hour ago',
        'icon': Iconsax.star,
        'color': Colors.blue,
        'isNew': false,
      },
      {
        'title': 'Payment Success',
        'subtitle': 'Your payment for Order #1234 was successful.',
        'time': '2 hours ago',
        'icon': Iconsax.tick_circle,
        'color': Colors.green,
        'isNew': false,
      },
    ];

    return Scaffold(
      backgroundColor: xbackgroundColor,
      appBar: AppBar(
        backgroundColor: xbackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Notifications",
          style: GoogleFonts.sora(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(22),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final note = notifications[index];
          return Dismissible(
            key: Key(note['title'] as String),
            background: Container(
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete_outline, color: Colors.red),
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))
                ],
              ),
              child: Row(
                children: [
                  // Animated Icon
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (note['color'] as Color).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      note['icon'] as IconData,
                      color: note['color'] as Color,
                      size: 24,
                    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                     .rotate(begin: -0.1, end: 0.1, duration: 2.seconds, curve: Curves.easeInOut),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      note['title'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  if (note['isNew'] as bool)
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                                    ).animate(onPlay: (controller) => controller.repeat())
                                     .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), duration: 600.ms, curve: Curves.easeInOut)
                                     .then()
                                     .scale(begin: const Offset(1.2, 1.2), end: const Offset(0.8, 0.8)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              note['time'] as String,
                              style: GoogleFonts.sora(fontSize: 12, color: xsecondaryColor),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          note['subtitle'] as String,
                          style: GoogleFonts.sora(fontSize: 14, color: xsecondaryColor, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate(delay: (index * 150).ms)
             .fadeIn(duration: 500.ms)
             .slideX(begin: 0.1, end: 0, curve: Curves.easeOutQuart),
          );
        },
      ),
    );
  }
}
