import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CoffeeProvider>(context);
    final cartItems = provider.cartItems;

    return Scaffold(
      backgroundColor: xbackgroundColor,
      appBar: AppBar(
        backgroundColor: xbackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Cart",
          style: GoogleFonts.sora(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 100, color: xsecondaryColor.withOpacity(0.3))
                    .animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .moveY(begin: -10, end: 10, duration: 2.seconds, curve: Curves.easeInOut),
                  const SizedBox(height: 20),
                  Text(
                    "Your cart is empty",
                    style: GoogleFonts.sora(fontSize: 18, color: xsecondaryColor),
                  ),
                ],
              ),
            ).animate().fadeIn()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(22),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(item.coffee.image, width: 90, height: 90, fit: BoxFit.cover),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.coffee.name,
                                    style: GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    item.coffee.type,
                                    style: GoogleFonts.sora(fontSize: 13, color: xsecondaryColor),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "\$${(item.coffee.price * item.quantity).toStringAsFixed(2)}",
                                        style: GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.bold, color: xprimaryColor),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: xbackgroundColor,
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        child: Row(
                                          children: [
                                            IconButton(
                                              onPressed: () => provider.decrementQuantity(item.coffee),
                                              icon: const Icon(Icons.remove, size: 18),
                                              constraints: const BoxConstraints(),
                                            ),
                                            Text(
                                              "${item.quantity}",
                                              style: GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.bold),
                                            ).animate(key: ValueKey(item.quantity))
                                             .scale(duration: 200.ms, curve: Curves.easeOutBack),
                                            IconButton(
                                              onPressed: () => provider.incrementQuantity(item.coffee),
                                              icon: const Icon(Icons.add, size: 18),
                                              constraints: const BoxConstraints(),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ).animate(delay: (index * 100).ms)
                       .fadeIn(duration: 500.ms)
                       .slideX(begin: 0.2, end: 0, curve: Curves.easeOutQuart);
                    },
                  ),
                ),
                
                // Bottom Checkout Section
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 30)],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Amount", style: GoogleFonts.sora(fontSize: 16, color: xsecondaryColor)),
                          Text(
                            "\$${provider.totalPrice.toStringAsFixed(2)}",
                            style: GoogleFonts.sora(fontSize: 26, fontWeight: FontWeight.bold, color: xprimaryColor),
                          ).animate(key: ValueKey(provider.totalPrice))
                           .shimmer(duration: 1.seconds, color: xprimaryColor.withOpacity(0.5)),
                        ],
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        height: 65,
                        child: ElevatedButton(
                          onPressed: () {
                            provider.clearCart();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Order Placed Successfully!", style: GoogleFonts.sora(fontWeight: FontWeight.bold)),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: xprimaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            elevation: 0,
                          ),
                          child: Text(
                            "Checkout",
                            style: GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                         .shimmer(delay: 2.seconds, duration: 2.seconds, color: Colors.white24),
                      ),
                    ],
                  ),
                ).animate().slideY(begin: 1, end: 0, duration: 600.ms, curve: Curves.easeOutQuart),
              ],
            ),
    );
  }
}
