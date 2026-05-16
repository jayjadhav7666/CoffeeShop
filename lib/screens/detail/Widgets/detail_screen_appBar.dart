import 'package:coffee_shop/models/coffe_model.dart';
import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class DetailScreenAppbar extends StatelessWidget {
  final Coffee coffee;
  const DetailScreenAppbar({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CoffeeProvider>(context);
    final isFav = provider.isFavorite(coffee);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 23,
          ),
        ),
        Text(
          "Details",
          style: GoogleFonts.sora(
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          onPressed: () {
            provider.toggleFavorite(coffee);
          },
          icon: Icon(
            isFav ? Iconsax.heart5 : Iconsax.heart,
            size: 26,
            color: isFav ? Colors.red : Colors.black,
          ),
        ),
      ],
    );
  }
}
