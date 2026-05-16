import 'package:coffee_shop/screens/favorite/favorite_screen.dart';
import 'package:coffee_shop/screens/home/home_screen.dart';
import 'package:coffee_shop/screens/notification/notification_screen.dart';
import 'package:coffee_shop/screens/shopping/shopping_screen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

final menu = [
  {
    'icon': Iconsax.home5,
    'destination': const HomeScreen(),
  },
  {
    'icon': Iconsax.heart,
    'destination': const FavoriteScreen(),
  },
  {
    'icon': Iconsax.shopping_bag,
    'destination': const ShoppingScreen(),
  },
  {
    'icon': Iconsax.notification,
    'destination': const NotificationScreen(),
  },
];
