import 'package:coffee_shop/colors.dart';
import 'package:coffee_shop/models/coffe_model.dart';
import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:coffee_shop/screens/detail/detail_sreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class Coffes extends StatefulWidget {
  final Coffee coffe;
  final bool showAddButton;
  final int index; // Added index for staggered animation
  const Coffes({super.key, required this.coffe, this.showAddButton = true, this.index = 0});

  @override
  State<Coffes> createState() => _CoffesState();
}

class _CoffesState extends State<Coffes> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CoffeeProvider>(context);
    final isFav = provider.isFavorite(widget.coffe);
    final quantity = provider.getItemQuantity(widget.coffe);

    return Animate(
      delay: (widget.index * 100).ms,
      effects: [
        FadeEffect(duration: 500.ms),
        SlideEffect(begin: const Offset(0, 0.2), end: Offset.zero, duration: 500.ms, curve: Curves.easeOutQuart),
        ScaleEffect(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 500.ms, curve: Curves.easeOutBack),
      ],
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailSreen(
                coffee: widget.coffe,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Hero(
                      tag: 'coffee_${widget.coffe.name}', // Improved hero tag
                      child: Image.asset(
                        widget.coffe.image,
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomLeft: Radius.circular(25),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "images/ic_star_filled.png",
                            height: 12,
                            width: 12,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            "${widget.coffe.rate}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                              color: Colors.white,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    child: IconButton(
                      onPressed: () {
                        provider.toggleFavorite(widget.coffe);
                      },
                      icon: Icon(
                        isFav ? Iconsax.heart5 : Iconsax.heart,
                        color: isFav ? Colors.red : Colors.white,
                        size: 24,
                      ).animate(target: isFav ? 1 : 0)
                       .scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3), duration: 200.ms, curve: Curves.bounceOut)
                       .then()
                       .scale(begin: const Offset(1.3, 1.3), end: const Offset(1, 1)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.coffe.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.sora(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      widget.coffe.type,
                      style: GoogleFonts.sora(
                        color: xsecondaryColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${widget.coffe.price}",
                      style: GoogleFonts.sora(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                    if (widget.showAddButton)
                      quantity > 0
                          ? Container(
                              decoration: BoxDecoration(
                                color: xbackgroundColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () => provider.decrementQuantity(widget.coffe),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(Icons.remove, size: 16, color: xprimaryColor),
                                    ),
                                  ),
                                  Text(
                                    "$quantity",
                                    style: GoogleFonts.sora(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 14,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => provider.addToCart(widget.coffe),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: xprimaryColor,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().scale(duration: 200.ms)
                          : InkWell(
                              onTap: () {
                                provider.addToCart(widget.coffe);
                              },
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: xprimaryColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ).animate().shimmer(duration: 2.seconds, color: Colors.white30),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
