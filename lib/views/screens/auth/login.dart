// ignore_for_file: prefer_const_constructors

import 'package:WAkSHW/views/screens/bottom_nav/BottomBarNav.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/forgot_password.dart';
import 'package:WAkSHW/views/screens/auth/signup.dart';
import 'package:WAkSHW/views/screens/home/home.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/double_white_contianers.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FocusNode _focusNodeEmail = FocusNode();
  final FocusNode _focusNodePassword = FocusNode();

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
        body: AnimatedListView(
          children: [
            Gap(40),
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
            DoubleWhiteContainers(
              child: AnimatedColumn(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyText(
                    text: "Welcome Back ! ",
                    size: 24,
                    weight: FontWeight.w700,
                  ),

                  SizedBox(height: 16),
                  Column(
                    children: [
                      MyTextField(
                        hint: "Email",
                        marginBottom: 12,
                        focusNode: _focusNodeEmail,
                      ),
                      MyTextField(
                        hint: "Password",
                        marginBottom: 12,
                        focusNode: _focusNodePassword,
                        suffix: Bounce(
                          onTap: () {},
                          child: CommonImageView(
                            imagePath: Assets.imagesUnhide, // Change icon
                            height: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Modified Sign In Button with Loading State
                  MyButton(
                    onTap: () {
                      Get.offAll(() => BottomNavBar());
                      
                    },

                    buttonText: "Sign In",
                    hasgrad: true,
                  
                  ),
                  MyText(
                    text: "Forgot Your Password?",
                    color: kSubText,
                    size: 14,
                    onTap: () {
                      Get.to(() => ForgotPasswordScreen());
                    },
                    paddingTop: 16,
                    paddingBottom: 24,
                    weight: FontWeight.w500,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: "Doesn't have an account ?",
                        color: kSubText,
                        size: 14,
                        weight: FontWeight.w400,
                      ),
                      MyText(
                        onTap: () {
                          Get.to(() => SignUpScreen());
                        },
                        text: " Sign up",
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
