// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/login.dart';
import 'package:WAkSHW/views/screens/auth/otp.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/double_white_contianers.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final FocusNode _focusNodeEmail = FocusNode();

  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_focusNodeEmail.hasFocus) {
          _focusNodeEmail.unfocus();
        }
      },
      child: Scaffold(
        body: ListView(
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
                  MyText(
                    text: "Forgot Password",
                    size: 24,
                    weight: FontWeight.w700,
                  ),
                  MyText(
                    text:
                        "Enter your email address and we'll\nsend you an OTP to reset your password.",
                    size: 14,
                    color: kSubText,
                    textAlign: TextAlign.center,
                    weight: FontWeight.w400,
                  ),
                  SizedBox(height: 16),
                  MyTextField(
                    hint: "Email",
                    marginBottom: 12,
                    controller: _emailController,
                    focusNode: _focusNodeEmail,
                  ),
                  // Modified Send Button with Loading State
                  MyButton(
                    onTap: () {
                      Get.to(() => OtpScreen(email: ''));
                    },
                    hasgrad: true,
                    buttonText: "Send OTP",
                  ),
                  Gap(24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: "Back to",
                        color: kSubText,
                        size: 14,
                        weight: FontWeight.w400,
                      ),
                      MyText(
                        text: " Sign In",
                        color: kSubText,
                        onTap: () {
                          Get.offAll(() => LoginScreen());
                        },
                        size: 14,
                        weight: FontWeight.w400,
                      ),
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
