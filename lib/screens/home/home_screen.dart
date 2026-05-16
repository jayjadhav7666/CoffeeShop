import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/models/coffe_model.dart';
import 'package:coffee_shop/screens/home/widgets/products.dart';
import 'package:coffee_shop/screens/home/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<List<Coffee>> types = [
    listOfCoffee,
    machiato,
    latte,
    amerciano,
    cappuccino,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: xbackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Stack(
              children: [
                Container(
                  height: 280,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        Color.fromARGB(255, 17, 17, 17),
                        Color.fromARGB(255, 49, 49, 49),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 800.ms),
                headerParts(),
              ],
            )
          ],
        ),
      ),
    );
  }

  Padding headerParts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Text(
            "Location",
            style: GoogleFonts.sora(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: xsecondaryColor,
            ),
          ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
          Row(
            children: [
              Text(
                "Narhe, Pune",
                style: GoogleFonts.sora(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 22,
                color: xprimaryColor,
              ),
            ],
          ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2),
          const SizedBox(height: 20),

          // Glowing Search Bar
          const SearchBarHome().animate()
            .fadeIn(delay: 400.ms)
            .scale(begin: const Offset(0.95, 0.95), duration: 600.ms, curve: Curves.easeOutBack),
          
          const SizedBox(height: 30),

          // Parallax Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              children: [
                Image.asset(
                  "images/Banner.png",
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                 .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 5.seconds),
              ],
            ),
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

          const SizedBox(height: 25),

          // Categories with Elastic Indicator
          Padding(
            padding: const EdgeInsetsGeometry.only(left: 10),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: coffeeCategories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = currentIndex == index;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: isSelected ? xprimaryColor : Colors.white,
                          boxShadow: isSelected ? [BoxShadow(color: xprimaryColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : [],
                        ),
                        child: Center(
                          child: Text(
                            coffeeCategories[index],
                            style: GoogleFonts.sora(
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                fontSize: 14,
                                color: isSelected ? Colors.white : Colors.black87),
                          ),
                        ),
                      ).animate(target: isSelected ? 1 : 0)
                       .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 200.ms, curve: Curves.easeOutBack),
                    );
                  }),
            ).animate().fadeIn(delay: 600.ms),
          ),


          // Grid with Staggered Items
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 20,
              mainAxisExtent: 280,
            ),
            itemCount: types[currentIndex].length,
            itemBuilder: (context, index) {
              return Coffes(
                coffe: types[currentIndex][index],
                index: index,
              );
            },
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
