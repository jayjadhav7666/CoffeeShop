import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/models/coffe_model.dart';
import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:coffee_shop/screens/detail/Widgets/detail_screen_appBar.dart';
import 'package:coffee_shop/widgets/common_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

class DetailSreen extends StatefulWidget {
  final Coffee coffee;
  const DetailSreen({super.key, required this.coffee});

  @override
  State<DetailSreen> createState() => _DetailSreenState();
}

class _DetailSreenState extends State<DetailSreen> {
  String selectedIndex = 'M';
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CoffeeProvider>(context);
    final quantity = provider.getItemQuantity(widget.coffee);

    return Scaffold(
      backgroundColor: xbackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  children: [
                    DetailScreenAppbar(coffee: widget.coffee),
                    const SizedBox(height: 15),
                    
                    // Hero Image with Parallax & Zoom
                    ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Hero(
                        tag: 'coffee_${widget.coffee.name}',
                        child: Image.asset(
                          widget.coffee.image,
                          height: 350,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ).animate().scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), duration: 800.ms, curve: Curves.easeOutQuart),
                    
                    const SizedBox(height: 20),
                    
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.coffee.name,
                                    style: GoogleFonts.sora(
                                      fontSize: 28,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
                                  Text(
                                    widget.coffee.type,
                                    style: GoogleFonts.sora(
                                      fontSize: 14,
                                      color: xsecondaryColor,
                                    ),
                                  ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2),
                                ],
                              ),
                            ),
                            
                            // Floating Star Rating
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star_rounded, color: Colors.amber, size: 24),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${widget.coffee.rate}",
                                    style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(delay: 400.ms).scale(),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Icons Row (Bike, Bean, Milk)
                        Row(
                          children: [
                            "images/bike.png",
                            "images/bean.png",
                            "images/milk.png",
                          ].asMap().entries.map(
                            (entry) {
                              return Container(
                                margin: const EdgeInsets.only(right: 15),
                                width: 55,
                                height: 55,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Image.asset(entry.value, height: 30, width: 30),
                              ).animate(delay: (500 + entry.key * 100).ms)
                               .fadeIn()
                               .scale(curve: Curves.easeOutBack);
                            },
                          ).toList(),
                        ),
                        
                        const SizedBox(height: 25),
                        const Divider(thickness: 1, color: Colors.black12),
                        const SizedBox(height: 25),
                        
                        // Description
                        Text(
                          "Description",
                          style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: 18),
                        ).animate().fadeIn(delay: 700.ms),
                        const SizedBox(height: 10),
                        ReadMoreText(
                          widget.coffee.description,
                          trimLength: 120,
                          style: GoogleFonts.sora(fontSize: 15, color: xsecondaryColor, height: 1.5),
                          moreStyle: GoogleFonts.sora(fontWeight: FontWeight.bold, color: xprimaryColor),
                          lessStyle: GoogleFonts.sora(fontWeight: FontWeight.bold, color: xprimaryColor),
                        ).animate().fadeIn(delay: 800.ms),
                        
                        const SizedBox(height: 25),
                        
                        // Size Selection
                        Text(
                          "Size",
                          style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: 18),
                        ).animate().fadeIn(delay: 900.ms),
                        const SizedBox(height: 15),
                        Row(
                          children: ['S', 'M', 'L'].map((e) {
                            bool isSelect = selectedIndex == e;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => selectedIndex = e),
                                child: Container(
                                  height: 45,
                                  margin: const EdgeInsets.symmetric(horizontal: 5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: isSelect ? xprimaryColor.withOpacity(0.1) : Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: isSelect ? xprimaryColor : Colors.black12, width: 2),
                                  ),
                                  child: Text(
                                    e,
                                    style: GoogleFonts.sora(
                                      fontSize: 16,
                                      fontWeight: isSelect ? FontWeight.bold : FontWeight.normal,
                                      color: isSelect ? xprimaryColor : Colors.black,
                                    ),
                                  ),
                                ),
                              ).animate(target: isSelect ? 1 : 0)
                               .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 200.ms),
                            );
                          }).toList(),
                        ).animate().fadeIn(delay: 1000.ms),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Price", style: GoogleFonts.sora(fontSize: 14, color: xsecondaryColor)),
                Text("\$${widget.coffee.price}", style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: 24, color: xprimaryColor)),
              ],
            ),
            const SizedBox(width: 30),
            Expanded(
              child: quantity > 0
                  ? Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: xbackgroundColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(onPressed: () => provider.decrementQuantity(widget.coffee), icon: Icon(Icons.remove, color: xprimaryColor)),
                          Text("$quantity", style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.bold)),
                          IconButton(onPressed: () => provider.addToCart(widget.coffee), icon: Icon(Icons.add, color: xprimaryColor)),
                        ],
                      ),
                    )
                  : CommonButton(
                      title: "Buy Now",
                      onTap: () => provider.addToCart(widget.coffee),
                    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                     .shimmer(delay: 2.seconds, duration: 1.5.seconds, color: Colors.white24),
            ),
          ],
        ),
      ).animate().slideY(begin: 1, end: 0, duration: 600.ms, curve: Curves.easeOutQuart),
    );
  }
}
