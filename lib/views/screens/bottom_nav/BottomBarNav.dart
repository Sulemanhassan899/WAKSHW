import 'dart:developer';
import 'package:WAkSHW/views/screens/cart/cart.dart';
import 'package:WAkSHW/views/screens/history_module/history_main.dart';
import 'package:WAkSHW/views/screens/product_module/product_main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/home/home.dart';
import 'package:WAkSHW/views/screens/profile/profile_settings.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  late List<Map<String, dynamic>> items;

  final List<Widget> screens = [
    const HomeScreen(),

    const OrderHistoryScreen(),
    const CartScreen(),
    const ProfileSettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments is int) {
      currentIndex = Get.arguments as int;
    }
    updateItems();
  }

  void updateItems() {
    items = [
      {'image': currentIndex == 0 ? Assets.imagesHouse2 : Assets.imagesHouse},

      {
        'image':
            currentIndex == 1 ? Assets.imagesHistory2 : Assets.imagesHistory,
      },
      {
        'image':
            currentIndex == 2
                ? Assets.imagesProductLogo
                : Assets.imagesProduct2Logo,
      },
      {
        'image':
            currentIndex == 3 ? Assets.imagesProfile2 : Assets.imagesProfile,
      },
    ];
  }

  void handleNavigation(int index) {
    setState(() {
      currentIndex = index;
      updateItems();
      log("Current Index: $currentIndex");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: screens[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            backgroundColor: kWhite,
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndex,
            onTap: handleNavigation,
            showSelectedLabels: false,
            showUnselectedLabels: false,

            selectedItemColor: kPrimaryColor,
            unselectedItemColor: Colors.grey,
            elevation: 5,
            items: List.generate(items.length, (index) {
              return BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Image.asset(items[index]['image']!, height: 26),
                ),
                label: '',
              );
            }),
          ),
        ),
      ),
    );
  }
}
