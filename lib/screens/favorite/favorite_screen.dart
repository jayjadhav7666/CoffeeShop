import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:coffee_shop/screens/home/widgets/products.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CoffeeProvider>(context);
    final favorites = provider.favoriteItems;

    return Scaffold(
      backgroundColor: xbackgroundColor,
      appBar: AppBar(
        backgroundColor: xbackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Wishlist",
          style: GoogleFonts.sora(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Background floating blurred circles for luxury feel
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: xprimaryColor.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .move(begin: const Offset(0, 0), end: const Offset(30, 50), duration: 10.seconds),
          ),
          
          favorites.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border, size: 100, color: xsecondaryColor.withOpacity(0.2))
                        .animate(onPlay: (controller) => controller.repeat(reverse: true))
                        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1), duration: 2.seconds),
                      const SizedBox(height: 20),
                      Text(
                        "Your wishlist is empty",
                        style: GoogleFonts.sora(fontSize: 18, color: xsecondaryColor),
                      ),
                    ],
                  ),
                ).animate().fadeIn()
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: GridView.builder(
                    padding: const EdgeInsets.only(top: 10, bottom: 100),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 20,
                      mainAxisExtent: 280,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      return Coffes(
                        coffe: favorites[index],
                        showAddButton: false,
                        index: index,
                      ).animate()
                       .fadeIn(duration: 600.ms, delay: (index * 100).ms)
                       .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack);
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
