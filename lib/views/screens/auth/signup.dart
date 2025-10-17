// ignore_for_file: prefer_const_constructors

import 'package:WAkSHW/views/screens/bottom_nav/BottomBarNav.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/login.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/double_white_contianers.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final FocusNode _focusNodeEmail = FocusNode();
  final FocusNode _focusNodeFullName = FocusNode();
  final FocusNode _focusNodePassword = FocusNode();
  final FocusNode _focusNodeConfrimPassword = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_focusNodeEmail.hasFocus ||
            _focusNodePassword.hasFocus ||
            _focusNodeConfrimPassword.hasFocus) {
          _focusNodeEmail.unfocus();
          _focusNodePassword.unfocus();
          _focusNodeConfrimPassword.unfocus();
        }
      },
      child: Scaffold(
        body: AnimatedListView(
          children: [
            Gap(20),
            Bounce(
              onTap: () {
                Get.back();
              },
              child: Row(
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesBackWhite,
                    height: 32,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesLogo,
                      height: 100,
                      radius: 20,
                    ),
                    Gap(20),
                    MyText(
                      text: "WAKSHW\nWholesale Footwear",
                      size: 20,
                      lineHeight: 1.5,
                      textAlign: TextAlign.center,
                      letterSpacing: 5,
                      color: kWhite,
                      weight: FontWeight.w900,
                    ),
                  ],
                ),
              ],
            ),

            Gap(30),
            DoubleWhiteContainers2(
              child: AnimatedColumn(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      MyText(
                        text: "Get started Free",
                        size: 24,
                        weight: FontWeight.w700,
                      ),
                      MyText(
                        text: "Free forever. No credit card needed.",
                        size: 14,
                        color: kSubText,
                        letterSpacing: 0.05,
                        weight: FontWeight.w400,
                      ),
                      SizedBox(height: 16),
                      MyTextField(
                        hint: "Full Name",
                        marginBottom: 12,
                        focusNode: _focusNodeFullName,
                      ),
                      MyTextField(
                        hint: "Email",
                        marginBottom: 12,

                        focusNode: _focusNodeEmail,
                      ),

                      MyTextField(
                        hint: "Password",
                        marginBottom: 12,
                        // Toggle visibility
                        suffix: Bounce(
                          onTap: () {},
                          child: CommonImageView(
                            imagePath: Assets.imagesUnhide, // Change icon
                            height: 18,
                          ),
                        ),

                        focusNode: _focusNodePassword,
                      ),

                      MyTextField(
                        hint: "Confirm Password",
                        suffix: Bounce(
                          onTap: () {},
                          child: CommonImageView(
                            imagePath: Assets.imagesUnhide, // Change icon
                            height: 18,
                          ),
                        ),
                        marginBottom: 12,

                        focusNode: _focusNodeConfrimPassword,
                      ),
                      MyButton(
                        onTap: () {
                          Get.offAll(() => BottomNavBar());
                        },
                        buttonText: "Sign Up",
                        hasgrad: true,
                      ),
                      Gap(24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MyText(
                            text: "Already have an account ?",
                            color: kSubText,
                            size: 14,
                            weight: FontWeight.w400,
                          ),
                          MyText(
                            text: " Sign In",
                            onTap: () {
                              Get.offAll(() => LoginScreen());
                            },
                            color: kSubText,
                            size: 14,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),

                      // Modified Google Sign Up Button with Loading State
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
