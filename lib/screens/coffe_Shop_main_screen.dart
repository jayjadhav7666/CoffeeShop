import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/models/icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CoffeShopMainScreen extends StatefulWidget {
  const CoffeShopMainScreen({super.key});

  @override
  State<CoffeShopMainScreen> createState() => _CoffeShopMainScreenState();
}

class _CoffeShopMainScreenState extends State<CoffeShopMainScreen> {
  int selectedIndex = 0;
  
  @override
  Widget build(BuildContext context) {  
    return Scaffold(
      backgroundColor: xbackgroundColor,
      body: PageTransitionSwitcher(
        selectedIndex: selectedIndex,
        child: menu[selectedIndex]['destination'] as Widget,
      ),
      bottomNavigationBar: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              menu.length,
              (index) {
                bool isSelected = selectedIndex == index;
                IconData iconData = menu[index]['icon'] as IconData;
                
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          iconData,
                          color: isSelected ? xprimaryColor : xsecondaryColor,
                          size: 28,
                        ).animate(target: isSelected ? 1.0 : 0.0)
                         .scale(
                           begin: const Offset(1.0, 1.0), 
                           end: const Offset(1.2, 1.2), 
                           duration: 300.ms, 
                           curve: Curves.easeOutBack
                         )
                         .then()
                         .shake(hz: 4.0),
                        const SizedBox(height: 8),
                        AnimatedContainer(
                          duration: 300.ms,
                          curve: Curves.easeOutQuart,
                          height: 6,
                          width: isSelected ? 20.0 : 0.0,
                          decoration: BoxDecoration(
                            color: xprimaryColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: isSelected ? [
                              BoxShadow(
                                color: xprimaryColor.withOpacity(0.4), 
                                blurRadius: 8.0
                              )
                            ] : [],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ).animate().slideY(begin: 1.0, end: 0.0, duration: 800.ms, curve: Curves.easeOutQuart),
    );
  }
}

class PageTransitionSwitcher extends StatelessWidget {
  final int selectedIndex;
  final Widget child;

  const PageTransitionSwitcher({
    super.key,
    required this.selectedIndex,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      switchInCurve: Curves.easeOutQuart,
      switchOutCurve: Curves.easeInQuart,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Container(
        key: ValueKey<int>(selectedIndex),
        child: child,
      ),
    );
  }
}
