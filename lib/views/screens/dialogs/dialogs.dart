import 'package:WAkSHW/views/screens/bottom_nav/BottomBarNav.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/login.dart';
import 'package:WAkSHW/views/screens/home/home.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/custom_animated_row.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class DialogHelper {
  static void RestPasswordDialog(BuildContext context) {
    Get.dialog(
      AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            child: AnimatedColumn(
              children: [
                const Gap(20),
                CommonImageView(
                  imagePath: Assets.imagesScuessNew,
                  height: 130,
                  width: 130,
                ),
                const Gap(20),
                const MyText(
                  text: "Password Changed",
                  size: 24,
                  color: kBlack,
                  weight: FontWeight.w700,
                  textAlign: TextAlign.center,
                ),
                const Gap(10),
                const MyText(
                  text: "Your account password has been changed successfully.",

                  size: 14,
                  color: kSubText4,
                  paddingBottom: 32,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                MyButton(
                  hasgrad: true,
                  buttonText: 'Back to Login',
                  onTap: () {
                    Get.offAll(() => const LoginScreen());
                  },
                ),
                Gap(15),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void PaymentDialog(BuildContext context) {
    Get.dialog(
      AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            child: AnimatedColumn(
              children: [
                const Gap(20),
                CommonImageView(
                  imagePath: Assets.imagesScuessNew,
                  height: 100,
                  width: 100,
                ),
                const Gap(20),
                const MyText(
                  text: "Order Placed Successfully",
                  size: 16,
                  color: kBlack,
                  weight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                const Gap(10),
                const MyText(
                  text:
                      "Your Order#126372 is successfully placed. You will receive a confirmation message with details of your order.",

                  size: 12,
                  color: kSubText4,
                  paddingBottom: 32,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                MyButton(
                  hasgrad: true,
                  buttonText: 'Done',
                  onTap: () {
                    Get.offAll(() => const BottomNavBar(), arguments: 0);
                  },
                ),
                Gap(15),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void AddSucessDialog(BuildContext context) {
    Get.dialog(
      AnimatedColumn(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            child: AnimatedColumn(
              children: [
                const Gap(20),
                CommonImageView(
                  imagePath: Assets.imagesScuessNew,
                  height: 130,
                  width: 130,
                ),
                const Gap(20),
                const MyText(
                  text: "Added Successfully",
                  size: 24,
                  color: kBlack,
                  weight: FontWeight.w700,
                  textAlign: TextAlign.center,
                ),
                const Gap(10),
                const MyText(
                  text: "Your product has been added successfully.",

                  size: 14,
                  color: kSubText4,
                  paddingBottom: 32,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                MyButton(
                  hasgrad: true,
                  buttonText: 'Done',
                  onTap: () {
                    Get.offAll(() => HomeScreen());
                  },
                ),
                Gap(15),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void LogoutDialog(BuildContext context) {
    bool isLoading = false; // Track loading state

    Get.dialog(
      StatefulBuilder(
        builder: (context, setState) {
          return AnimatedColumn(
            animationDuration: 200,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: AppSizes.DEFAULT,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: AnimatedColumn(
                  children: [
                    CommonImageView(imagePath: Assets.imagesLogout, height: 60),
                    const SizedBox(height: 16),
                    const MyText(
                      text: "Logging out?",
                      size: 24,
                      color: kBlack,
                      weight: FontWeight.w700,
                      textAlign: TextAlign.center,
                    ),
                    const MyText(
                      text: "Are you sure you want to log out?",
                      size: 14,
                      color: kSubText4,
                      paddingBottom: 16,
                      paddingTop: 16,
                      weight: FontWeight.w500,
                      textAlign: TextAlign.center,
                    ),
                    AnimatedRow(
                      animationDuration: 200,
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: MyButton(
                            backgroundColor: kredColor,
                            buttonText: 'Yes, logout',
                            fontColor: kWhite,
                            onTap: () {
                              Get.offAll(() => const LoginScreen());
                            },
                          ),
                        ),
                        Expanded(
                          child: MyButton(
                            hasgrad: true,
                            buttonText: 'Not now',
                            backgroundColor: kPrimaryColor,
                            onTap: () {
                              if (!isLoading) {
                                // Only allow cancel if not loading
                                Get.back();
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      barrierDismissible: false, // Prevent dismissing while loading
    );
  }
}
