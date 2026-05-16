import 'package:coffee_shop/screens/coffe_Shop_main_screen.dart';
import 'package:coffee_shop/widgets/common_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        height: size.height,
        width: size.width,
        child: Stack(
          children: [
            // Background coffee image with Ken Burns effect
            Animate(
              onPlay: (controller) => controller.repeat(reverse: true),
              effects: [
                ScaleEffect(
                  begin: const Offset(1.0, 1.0),
                  end: const Offset(1.2, 1.2),
                  duration: 10.seconds,
                  curve: Curves.easeInOut,
                ),
              ],
              child: Image.asset(
                "images/onboarding.png",
                height: size.height / 1.3,
                width: size.width,
                fit: BoxFit.cover,
              ),
            ),
            
            // Gradient Overlay for Luxury feel
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.5),
                    Colors.black,
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: 45,
              right: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Headline with staggered fade + slide
                    Text(
                      "Fall in Love with Coffee in Blissful Delight!",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.sora(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.3,
                      ),
                    ).animate()
                     .fadeIn(duration: 800.ms)
                     .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack),
                    
                    const SizedBox(height: 10),
                    
                    // Subtitle with delay
                    Text(
                      "Welcome to our cozy coffee corner, where every cup is a delightful for you.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.sora(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[500],
                        height: 1.3,
                      ),
                    ).animate(delay: 300.ms)
                     .fadeIn(duration: 800.ms),
                    
                    const SizedBox(height: 30),

                    // CTA button with pulse and shimmer
                    Animate(
                      onPlay: (controller) => controller.repeat(),
                      effects: [
                        ShimmerEffect(
                          delay: 2.seconds,
                          duration: 1.5.seconds,
                          color: Colors.white24,
                        ),
                      ],
                      child: CommonButton(
                        title: 'Get Started',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CoffeShopMainScreen(),
                            ),
                          );
                        },
                      ).animate(
                        onPlay: (controller) => controller.repeat(reverse: true),
                      ).scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.05, 1.05),
                        duration: 1.seconds,
                        curve: Curves.easeInOut,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ).animate().fadeIn(duration: 1.seconds),
      ),
    );
  }
}
