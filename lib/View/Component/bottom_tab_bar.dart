import 'package:flutter/material.dart';
import 'package:sushi_app/View/Cart_page.dart';
import 'package:sushi_app/View/favorite_page.dart';
import 'package:sushi_app/View/home_page.dart';
import 'package:sushi_app/View/profile_page.dart';
import 'package:sushi_app/View/search_page.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

class BottomTabBar extends StatefulWidget {
  const BottomTabBar({super.key});

  @override
  State<BottomTabBar> createState() => _BottomTabBarState();
}

class _BottomTabBarState extends State<BottomTabBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    SearchPage(),
    CartPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: [
          HugeIcons.strokeRoundedHome01,
          HugeIcons.strokeRoundedSearch01,
          HugeIcons.strokeRoundedShoppingBag01,
          HugeIcons.strokeRoundedFavourite,
          HugeIcons.strokeRoundedProfile,
        ],
        activeIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        gapLocation: GapLocation.none,
        notchSmoothness: NotchSmoothness.smoothEdge,
        backgroundColor: Colors.white,
        activeColor: Colors.brown,
      ),
    );
  }
}
