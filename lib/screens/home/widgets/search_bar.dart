import 'package:coffee_shop/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchBarHome extends StatelessWidget {
  const SearchBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xff2a2a2a),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.asset(
                  "images/ic_search.png",
                  height: 30,
                  width: 30,
                ),
                const SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: TextField(
                    style: GoogleFonts.sora(fontSize: 16, color: Colors.white),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
                      border: InputBorder.none,
                      isDense: true,
                      hintText: 'Search Coffee',
                      hintStyle: GoogleFonts.sora(
                        fontSize: 16,
                        color: const Color.fromRGBO(162, 162, 162, 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          width: 15,
        ),
        Container(
          height: 60,
          width: 55,
          decoration: BoxDecoration(
            color: xprimaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Icon(
              Icons.tune,
              size: 28,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
