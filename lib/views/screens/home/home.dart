// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/cart/cart.dart';
import 'package:WAkSHW/views/screens/home/home_widgets.dart';
import 'package:WAkSHW/views/screens/profile/profile_settings.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FocusNode _focusNodeEmail = FocusNode();
  final FocusNode _focusNodePassword = FocusNode();

  final List<String> images = [
    Assets.imagesProduct,
    Assets.imagesProduct1,
    Assets.imagesProduct3,
    Assets.imagesProduct4,
    Assets.imagesProduct5,
    Assets.imagesProduct,
    Assets.imagesProduct1,
    Assets.imagesProduct3,
    Assets.imagesProduct4,
    Assets.imagesProduct5,
  ];

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 4), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        currentIndex = (currentIndex + 1) % images.length;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_focusNodeEmail.hasFocus || _focusNodePassword.hasFocus) {
          _focusNodeEmail.unfocus();
          _focusNodePassword.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: kWhite,
        body: Stack(
          children: [
            AnimatedListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bounce(
                        onTap: () {},
                        child: CommonImageView(
                          imagePath: Assets.imagesLogo,
                          height: 40,
                        ),
                      ),

                      Bounce(
                        onTap: () async {
                          const url = 'https://wakshw.com';
                          final Uri uri = Uri.parse(url);

                          // Try to open directly in Chrome
                          const chromePackage = 'com.android.chrome';

                          if (await canLaunchUrl(uri)) {
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                              webViewConfiguration: const WebViewConfiguration(
                                enableJavaScript: true,
                              ),
                            );
                          } else {
                            // Fallback: Open using Android intent for Chrome
                            await launchUrl(
                              Uri.parse('googlechrome://navigate?url=$url'),
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        },

                        child: Container(
                          margin: EdgeInsets.only(top: 6),
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            shape: BoxShape.rectangle,
                            color: kPrimaryColor,
                          ),
                          child: Center(
                            child: MyText(
                              text: "View Shops",
                              size: 12,

                              weight: FontWeight.w600,
                              color: kWhite,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: MyTextField(
                    marginBottom: 0,
                    filledColor: kWhite,
                    focusedFillColor: kWhite,
                    hint: "What can we help you find?",
                    hintColor: kSubText,
                    hintsize: 16,
                    radius: 16,
                    hintWeight: FontWeight.w400,
                    prefix: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CommonImageView(
                        imagePath: Assets.imagesSearchNormal,
                        height: 24,
                      ),
                    ),
                  ),
                ),
                Gap(16),
                Banner_image(images: images, currentIndex: currentIndex),
                CategoriesListviewBuilder(),
                NewArrivalListviewBuilder(),
                BestSellerListviewBuilder(),
                MenListviewBuilder(),
                WomenListviewBuilder(),
                KidsListviewBuilder(),
                Gap(30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
